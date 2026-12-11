The rakefile (rakefile.rb) at the root of this folder was updated in Q4 2026 to address an issue where rare, asynchronous parameter errors occur, causing approximately 1 in 6,000 simulation files to have at least one mismatched parameter value. The updated code adds an additional layer of mutex protection in the idf composition procedures (change made by Peter Ellis), and testing of this change (by Roger Baker) identified zero asynchronous issues after roughly 65,000 simulations.

An additional update to the rakefile incorporates an updated sizing map file, which was developed by Nicholas Fette and his team at Solaris. The sizing map tells Modelkit which object fields in EnergyPlus are autosizable, and provides a stable cross-walk between field names in the EnergyPlus SQL output file and the corresponding fields in the IDD+ (EnergyPlus Data Dictionary). Mr. Fette's updates add fields that have been incorporated into EnergyPlus between the prior sizing map version (generated for EnergyPlus version 9.2)  and the version currently being run (version 22.2). The updated sizing map (found at SWHC012-05 Occupancy Sensor\sizing-map\22-2.csv) needs to be copied to the ModelKit program location, which is typically located on the user's computer as shown here (folder location based on Windows 11 install):

[Program Files (x86)]-
  → [Modelkit Caboodle]-
     → [lib]-
       → [rubygems]-
         → [gems]-
         → [modelkit-energyplus-0.3.0]-
           → [resources]-
             → [sizing-map]-
               -→ 8-0.csv
               -→ 9-0.csv
               -→ 9-1.csv
               -→ 9-2.csv
NEW ->         -→ 22-2.csv       <-NEW

The updated rakefile, plus associated .modelkit-config and global.pxv files, are now located, by default, at the top of this measures directory. New measures do not need to copy these files into the individual measures folder, and they should rely on these files in their current location. The following diagram shows where the updated files are, relative to the commercial measures:

<repository>-
   → [commercial measures]-
      -→ rakefile.rb
      -→ .modelkit-config
      -→ global.pxv
      → [HVAC_Boiler_Variants]
     ...
      → [SWXX000-00 Measure Name]
   → [prototypes]
   → [querylibrary]
   → [residential measures}
   → [scripts]
   → [templates]
   → [weather]

Note that these changes do not currently apply to the residential measures, which will be separately addressed.

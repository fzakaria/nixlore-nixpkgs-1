From: "hughobrien" <hughobrien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] binary-object-scanner: init at 3.3.1
Date: Tue, 10 Dec 2024 07:43:14 +0000
Message-ID: <363844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363844
X-GitHub-Login: hughobrien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Introduce [SabreTools/BinaryObjectScanner](https://github.com/SabreTools/BinaryObjectScanner), providing two utilities:
* `ProtectionScan`
* `ExtractionTool`

## ProtectionScan
A utility to scan for protection schemes such as [SafeDisc](https://en.wikipedia.org/wiki/SafeDisc) and [SecuRom](https://en.wikipedia.org/wiki/SecuROM).
```shell
> ProtectionScan -d /data/total-annihilation-kingdoms
<snip>
Time elapsed: 00:00:11.1654946
/data/total-annihilation-kingdoms:  SafeDisc 1.00.025-1.41.001
/data/total-annihilation-kingdoms/TAK/00000001.TMP:  SafeDisc 1.00.025-1.41.001
/data/total-annihilation-kingdoms/TAK/data1.hdr/: Macrovision Security Driver / SafeDisc 1.06.000-1.20.001, SafeDisc 1.07.000-1.11.000, SafeDisc 1.11.000, SafeDisc 1/Lite
/data/total-annihilation-kingdoms/TAK/data1.hdr/clcd16.dll: SafeDisc 1.06.000-1.50.020/Lite
/data/total-annihilation-kingdoms/TAK/data1.hdr/clcd32.dll: SafeDisc 1.11.000
/data/total-annihilation-kingdoms/TAK/data1.hdr/clokspl.exe: SafeDisc 1.11.000
/data/total-annihilation-kingdoms/TAK/data1.hdr/dplayerx.dll: SafeDisc 1.07.000-1.11.000
/data/total-annihilation-kingdoms/TAK/data1.hdr/drvmgt.dll: SafeDisc 1.11.000
/data/total-annihilation-kingdoms/TAK/data1.hdr/Kingdoms.exe:  SafeDisc 1.11.000
/data/total-annihilation-kingdoms/TAK/data1.hdr/KINGDOMS.icd:  SafeDisc 1.11.000
/data/total-annihilation-kingdoms/TAK/data1.hdr/secdrv.sys: Macrovision Security Driver / SafeDisc 1.06.000-1.20.001
/data/total-annihilation-kingdoms/TAK/data1.hdr/setup.exe: Wise Installation Wizard Module
/data/total-annihilation-kingdoms/TAK/data1.hdr/setup.exe/UNWISEDIR/unwise32.exe: Embedded Executable
/data/total-annihilation-kingdoms/TAK/data1.hdr/setup.exe/WISE0002: Wise Installation Wizard Module
/data/total-annihilation-kingdoms/TAK/data1.hdr/upgrade.dll: Embedded Executable
```
To be explicit, this tool only detects such systems, it does not modify the files.

## ExtractionTool
A utility to extract files from common game asset and general software packaging formats (e.g. WAD3), [full list](https://github.com/SabreTools/BinaryObjectScanner?tab=readme-ov-file#executable-packers-detected))
```shell
❯ ExtractionTool Redist/AdobeReader/AcroRead.msi -o out
Checking possible path: Redist/AdobeReader/AcroRead.msi
Attempting to extract all files from Redist/AdobeReader/AcroRead.msi
Extracting CFB contents
❯ ls out                    
\u{5}DigitalSignature     Binary.ISSetupFilesHelper  Binary.SxsUninstallCA  Icon                      ModuleSignature                 Upgrade
\u{5}SummaryInformation   Binary.IWActs              CheckBox               Icon.APIFile_8.ico        MsiAssembly                     UpgradeCode
_Columns                  Binary.NewBinary2          CompLocator            Icon.FDFFile_8.ico        MsiAssemblyName                 Verb
_StringData               Binary.NewBinary3          Component              Icon.PDFFile_8.ico        MsiDigitalCertificate           
_StringPool               Binary.NewBinary4          Condition              Icon.PDXFile_8.ico        MsiDigitalCertificate.AcroInst  
_Tables                   Binary.NewBinary5          Control                Icon.RMFFile_8.ico        MsiFileHash                     
_Validation               Binary.NewBinary6          ControlCondition       Icon.SC_Reader.exe        MsiPatchCertificate             
ActionText                Binary.NewBinary7          ControlEvent           Icon.SC_Synchronizer.ico  MsiSFCBypass                    
AdminExecuteSequence      Binary.NewBinary8          CreateFolder           Icon.SecStoreFile.ico     ProgId                          
AdminUISequence           Binary.NewBinary9          CustomAction           Icon.XDPFile_8.ico        Property                        
AdvtExecuteSequence       Binary.NewBinary10         DefragFiles            IniFile                   RadioButton                     
AppId                     Binary.NewBinary11         DeleteFiles            InstallExecuteSequence    Registry                        
AppSearch                 Binary.NewBinary12         Dialog                 InstallUISequence         RegLocator                      
AppsInUse                 Binary.NewBinary13         Directory              ISDistribution            RemoveFile                      
BackupAndRestoreRegistry  Binary.NewBinary14         DrLocator              ISSetupFile               RemoveRegistry                  
Binary                    Binary.NewBinary15         DuplicateFile          ISSetupFile.RunTimeMsi    ReserveCost                     
Binary.ABCPYDLL           Binary.NewBinary16         Error                  LaunchCondition           Shortcut                        
Binary.AcroTgts           Binary.NewBinary17         EventMapping           LockPermissions           Signature                       
Binary.ADelRCP            Binary.NewBinary18         Extension              Media                     SxsMsmGenComponents             
Binary.AdobeIsf           Binary.PerfInst            Feature                MIME                      TextStyle                       
Binary.GenericRunningMan  Binary.PRENUM              FeatureComponents      ModuleComponents          TypeLib                         
Binary.InstALM            Binary.ReaderBanner        File                   ModuleDependency          UIText                          
```
## Things done

- Built on platform(s)
  - [X] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [X] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [25.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/363844
base-commit: 3fd7822601de3de0d4d3776f1ad5a20fda6fe2ea

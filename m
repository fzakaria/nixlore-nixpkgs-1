From: "hftsai256" <hftsai256@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: qttranslations-6.9.0 cross (x86_64-linux -> aarch64-linux)
Date: Fri, 09 May 2025 19:23:06 +0000
Message-ID: <405691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/405691
X-GitHub-Login: hftsai256
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

The failure occurs when cross-building a minimal Raspberry Pi 4 SD image with flake with `nix build .`
```
{
  description = "Base system for raspberry pi 4";
  inputs = {
    nixpkgs.url = "nixpkgs/nixos-unstable";
    nixos-hardware.url = "nixos-hardware/master";
  };

  outputs = { self, nixpkgs, nixos-hardware, ... }:
  {
    packages.x86_64-linux = rec {
      piSystem = nixpkgs.lib.nixosSystem {
        modules = [
          "${nixpkgs}/nixos/modules/installer/sd-card/sd-image-aarch64-installer.nix"
          { 
            nixpkgs.config.allowUnsupportedSystem = true;
            nixpkgs.config.allowUnfree = true;
            nixpkgs.hostPlatform.system = "aarch64-linux";
            nixpkgs.buildPlatform.system = "x86_64-linux";
            networking.networkmanager.enable = true;
            networking.wireless.enable = false;
          }
          nixos-hardware.nixosModules.raspberry-pi-4
        ];
      };

      default = piSystem.config.system.build.sdImage;
    };
  };
}
```
The failing package is `networkmanager`

### Can Hydra reproduce this build failure?

Hydra is currently rebuilding this package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
Running phase: qtPreHook
@nix { "action": "setPhase", "phase": "qtPreHook" }
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/0sw6ynllmwan5jhbcz1hy73f7c0p5wni-qttranslations-everywhere-src-6.9.0.tar.xz
source root is qttranslations-everywhere-src-6.9.0
setting SOURCE_DATE_EPOCH to timestamp 1743324505 of file "qttranslations-everywhere-src-6.9.0/.QT-ENTERPRISE-LICENSE-AGREEMENT"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
fixing cmake files...
cmake flags: -GNinja -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_>
-- The CXX compiler identification is GNU 14.2.1
-- The C compiler identification is GNU 14.2.1
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/dc6bahp3f5af2rxz3pal9m3kp4vx4rpy-gcc-wrapper-14.2.1.20250322/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/dc6bahp3f5af2rxz3pal9m3kp4vx4rpy-gcc-wrapper-14.2.1.20250322/bin/gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Success
-- Found Threads: TRUE
-- Performing Test HAVE_STDATOMIC
-- Performing Test HAVE_STDATOMIC - Success
-- Found WrapAtomic: TRUE
CMake Warning at translations/CMakeLists.txt:95 (message):
  Directory
  '/build/qttranslations-everywhere-src-6.9.0/translations/../../qtbase/src'
  for qtbase does not exist.  Skipping...
Call Stack (most recent call first):
  translations/CMakeLists.txt:182 (add_ts_targets)


CMake Warning at translations/CMakeLists.txt:95 (message):
  Directory
  '/build/qttranslations-everywhere-src-6.9.0/translations/../../qtactiveqt/src'
  for qtbase does not exist.  Skipping...
Call Stack (most recent call first):
  translations/CMakeLists.txt:182 (add_ts_targets)


CMake Warning at translations/CMakeLists.txt:95 (message):
  Directory
  '/build/qttranslations-everywhere-src-6.9.0/translations/../../qtimageformats/src'
  for qtbase does not exist.  Skipping...
Call Stack (most recent call first):
  translations/CMakeLists.txt:182 (add_ts_targets)


CMake Warning at translations/CMakeLists.txt:125 (message):
  No source files located for qtbase, skipping target creation
Call Stack (most recent call first):
  translations/CMakeLists.txt:182 (add_ts_targets)


CMake Warning at translations/CMakeLists.txt:95 (message):
  Directory
  '/build/qttranslations-everywhere-src-6.9.0/translations/../../qtdeclarative/src'
  for qtdeclarative does not exist.  Skipping...
Call Stack (most recent call first):
  translations/CMakeLists.txt:190 (add_ts_targets)


CMake Warning at translations/CMakeLists.txt:125 (message):
  No source files located for qtdeclarative, skipping target creation
Call Stack (most recent call first):
  translations/CMakeLists.txt:190 (add_ts_targets)


CMake Warning at translations/CMakeLists.txt:95 (message):
  Directory
  '/build/qttranslations-everywhere-src-6.9.0/translations/../../qtmultimedia/src'
  for qtmultimedia does not exist.  Skipping...
Call Stack (most recent call first):
  translations/CMakeLists.txt:192 (add_ts_targets)


CMake Warning at translations/CMakeLists.txt:125 (message):
  No source files located for qtmultimedia, skipping target creation
Call Stack (most recent call first):
  translations/CMakeLists.txt:192 (add_ts_targets)


CMake Warning at translations/CMakeLists.txt:95 (message):
  Directory
  '/build/qttranslations-everywhere-src-6.9.0/translations/../../qtconnectivity/src'
  for qtconnectivity does not exist.  Skipping...
Call Stack (most recent call first):
  translations/CMakeLists.txt:197 (add_ts_targets)


CMake Warning at translations/CMakeLists.txt:125 (message):
  No source files located for qtconnectivity, skipping target creation
Call Stack (most recent call first):
  translations/CMakeLists.txt:197 (add_ts_targets)


CMake Warning at translations/CMakeLists.txt:95 (message):
  Directory
  '/build/qttranslations-everywhere-src-6.9.0/translations/../../qtlocation/src'
  for qtlocation does not exist.  Skipping...
Call Stack (most recent call first):
  translations/CMakeLists.txt:201 (add_ts_targets)


CMake Warning at translations/CMakeLists.txt:125 (message):
  No source files located for qtlocation, skipping target creation
Call Stack (most recent call first):
  translations/CMakeLists.txt:201 (add_ts_targets)


CMake Warning at translations/CMakeLists.txt:95 (message):
  Directory
  '/build/qttranslations-everywhere-src-6.9.0/translations/../../qtwebsockets/src'
  for qtwebsockets does not exist.  Skipping...
Call Stack (most recent call first):
  translations/CMakeLists.txt:205 (add_ts_targets)


CMake Warning at translations/CMakeLists.txt:125 (message):
  No source files located for qtwebsockets, skipping target creation
Call Stack (most recent call first):
  translations/CMakeLists.txt:205 (add_ts_targets)


CMake Warning at translations/CMakeLists.txt:95 (message):
  Directory
  '/build/qttranslations-everywhere-src-6.9.0/translations/../../qtserialport/src'
  for qtserialport does not exist.  Skipping...
Call Stack (most recent call first):
  translations/CMakeLists.txt:206 (add_ts_targets)


CMake Warning at translations/CMakeLists.txt:125 (message):
  No source files located for qtserialport, skipping target creation
Call Stack (most recent call first):
  translations/CMakeLists.txt:206 (add_ts_targets)


CMake Warning at translations/CMakeLists.txt:95 (message):
  Directory
  '/build/qttranslations-everywhere-src-6.9.0/translations/../../qtwebengine/src'
  for qtwebengine does not exist.  Skipping...
Call Stack (most recent call first):
  translations/CMakeLists.txt:207 (add_ts_targets)


CMake Warning at translations/CMakeLists.txt:125 (message):
  No source files located for qtwebengine, skipping target creation
Call Stack (most recent call first):
  translations/CMakeLists.txt:207 (add_ts_targets)


CMake Warning at translations/CMakeLists.txt:95 (message):
  Directory
  '/build/qttranslations-everywhere-src-6.9.0/translations/../../qttools/src/designer'
  for designer does not exist.  Skipping...
Call Stack (most recent call first):
  translations/CMakeLists.txt:208 (add_ts_targets)


CMake Warning at translations/CMakeLists.txt:95 (message):
  Directory
  '/build/qttranslations-everywhere-src-6.9.0/translations/../../qttools/src/shared/deviceskin'
  for designer does not exist.  Skipping...
Call Stack (most recent call first):
  translations/CMakeLists.txt:208 (add_ts_targets)


CMake Warning at translations/CMakeLists.txt:95 (message):
  Directory
  '/build/qttranslations-everywhere-src-6.9.0/translations/../../qttools/src/shared/findwidget'
  for designer does not exist.  Skipping...
Call Stack (most recent call first):
  translations/CMakeLists.txt:208 (add_ts_targets)


CMake Warning at translations/CMakeLists.txt:95 (message):
  Directory
  '/build/qttranslations-everywhere-src-6.9.0/translations/../../qttools/src/shared/fontpanel'
  for designer does not exist.  Skipping...
Call Stack (most recent call first):
  translations/CMakeLists.txt:208 (add_ts_targets)


CMake Warning at translations/CMakeLists.txt:95 (message):
  Directory
  '/build/qttranslations-everywhere-src-6.9.0/translations/../../qttools/src/shared/qtgradienteditor'
  for designer does not exist.  Skipping...
Call Stack (most recent call first):
  translations/CMakeLists.txt:208 (add_ts_targets)


CMake Warning at translations/CMakeLists.txt:95 (message):
  Directory
  '/build/qttranslations-everywhere-src-6.9.0/translations/../../qttools/src/shared/qtpropertybrowser'
  for designer does not exist.  Skipping...
Call Stack (most recent call first):
  translations/CMakeLists.txt:208 (add_ts_targets)


CMake Warning at translations/CMakeLists.txt:95 (message):
  Directory
  '/build/qttranslations-everywhere-src-6.9.0/translations/../../qttools/src/shared/qttoolbardialog'
  for designer does not exist.  Skipping...
Call Stack (most recent call first):
  translations/CMakeLists.txt:208 (add_ts_targets)


CMake Warning at translations/CMakeLists.txt:125 (message):
  No source files located for designer, skipping target creation
Call Stack (most recent call first):
  translations/CMakeLists.txt:208 (add_ts_targets)


CMake Warning at translations/CMakeLists.txt:95 (message):
  Directory
  '/build/qttranslations-everywhere-src-6.9.0/translations/../../qttools/src/linguist/linguist'
  for linguist does not exist.  Skipping...
Call Stack (most recent call first):
  translations/CMakeLists.txt:216 (add_ts_targets)


CMake Warning at translations/CMakeLists.txt:125 (message):
  No source files located for linguist, skipping target creation
Call Stack (most recent call first):
  translations/CMakeLists.txt:216 (add_ts_targets)


CMake Warning at translations/CMakeLists.txt:95 (message):
  Directory
  '/build/qttranslations-everywhere-src-6.9.0/translations/../../qttools/src/assistant/assistant'
  for assistant does not exist.  Skipping...
Call Stack (most recent call first):
  translations/CMakeLists.txt:217 (add_ts_targets)


CMake Warning at translations/CMakeLists.txt:95 (message):
  Directory
  '/build/qttranslations-everywhere-src-6.9.0/translations/../../qttools/src/shared/fontpanel'
  for assistant does not exist.  Skipping...
Call Stack (most recent call first):
  translations/CMakeLists.txt:217 (add_ts_targets)


CMake Warning at translations/CMakeLists.txt:125 (message):
  No source files located for assistant, skipping target creation
Call Stack (most recent call first):
  translations/CMakeLists.txt:217 (add_ts_targets)


CMake Warning at translations/CMakeLists.txt:95 (message):
  Directory
  '/build/qttranslations-everywhere-src-6.9.0/translations/../../qttools/src/assistant/help'
  for qt_help does not exist.  Skipping...
Call Stack (most recent call first):
  translations/CMakeLists.txt:219 (add_ts_targets)


CMake Warning at translations/CMakeLists.txt:125 (message):
  No source files located for qt_help, skipping target creation
Call Stack (most recent call first):
  translations/CMakeLists.txt:219 (add_ts_targets)



-- Configuring done (10.8s)
-- Generating done (0.2s)
CMake Warning:
  Manually-specified variables were not used by the project:

    CMAKE_EXPORT_NO_PACKAGE_REGISTRY
    CMAKE_INSTALL_NAME_DIR
    CMAKE_POLICY_DEFAULT_CMP0025


-- Build files have been written to: /build/qttranslations-everywhere-src-6.9.0/build
cmake: enabled parallel building
cmake: enabled parallel installing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j12
[1/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/assistant_ar.qm
[2/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/assistant_en.qm
[3/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/assistant_cs.qm
[4/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/assistant_bg.qm
[5/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/assistant_da.qm
[6/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/assistant_fr.qm
[7/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/assistant_hr.qm
[8/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/assistant_de.qm
[9/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/assistant_hu.qm
[10/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/assistant_ka.qm
[11/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/assistant_es.qm
[12/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/assistant_nl.qm
[13/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/assistant_pl.qm
[14/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/assistant_pt_BR.qm
[15/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/assistant_ko.qm
[16/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/assistant_ja.qm
[17/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/assistant_sk.qm
[18/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/assistant_sl.qm
[19/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/assistant_ru.qm
[20/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/assistant_tr.qm
[21/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/assistant_zh_CN.qm
[22/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/assistant_zh_TW.qm
[23/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/assistant_uk.qm
[24/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/designer_en.qm
[25/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/designer_ar.qm
[26/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/designer_da.qm
[27/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/designer_bg.qm
[28/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/designer_fr.qm
[29/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/designer_de.qm
[30/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/designer_hr.qm
[31/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/designer_es.qm
[32/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/designer_cs.qm
[33/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/designer_sl.qm
[34/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/designer_ja.qm
[35/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/designer_ka.qm
[36/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/designer_hu.qm
[37/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/designer_nl.qm
[38/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/designer_sk.qm
[39/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/designer_pl.qm
[40/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/designer_ko.qm
[41/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/designer_ru.qm
[42/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/designer_zh_CN.qm
[43/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/designer_tr.qm
[44/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/linguist_ar.qm
[45/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/linguist_cs.qm
[46/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/linguist_bg.qm
[47/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/linguist_da.qm
[48/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/designer_uk.qm
[49/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/linguist_es.qm
[50/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/designer_zh_TW.qm
[51/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/linguist_de.qm
[52/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/linguist_en.qm
[53/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/linguist_it.qm
[54/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/linguist_hr.qm
[55/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/linguist_fr.qm
[56/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/linguist_hu.qm
[57/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/linguist_pl.qm
[58/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/linguist_ja.qm
[59/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/linguist_tr.qm
[60/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/linguist_ko.qm
[61/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/linguist_sk.qm
[62/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/linguist_ka.qm
[63/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/linguist_nl.qm
[64/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/linguist_uk.qm
[65/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/linguist_sl.qm
[66/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/linguist_sv.qm
[67/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/linguist_ru.qm
[68/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/linguist_zh_TW.qm
[69/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qt_ca.qm
[70/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qt_es.qm
[71/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qt_ar.qm
[72/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qt_cs.qm
[73/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qt_da.qm
[74/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qt_fi.qm
[75/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qt_fa.qm
[76/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qt_de.qm
[77/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qt_en.qm
[78/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qt_fr.qm
[79/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/linguist_zh_CN.qm
[80/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qt_bg.qm
[81/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qt_gd.qm
[82/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qt_help_bg.qm
[83/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qt_help_ca.qm
[84/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qt_help_da.qm
[85/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qt_he.qm
[86/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qt_help_ar.qm
[87/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qt_help_en.qm
[88/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qt_help_fr.qm
[89/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qt_help_de.qm
[90/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qt_help_cs.qm
[91/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qt_help_gl.qm
[92/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qt_help_es.qm
[93/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qt_help_hu.qm
[94/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qt_help_nl.qm
[95/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qt_help_hr.qm
[96/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qt_help_ja.qm
[97/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qt_help_ko.qm
[98/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qt_help_it.qm
[99/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qt_help_ka.qm
[100/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qt_help_nn.qm
[101/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qt_help_pt_BR.qm
[102/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qt_help_pl.qm
[103/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qt_help_ru.qm
[104/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qt_help_tr.qm
[105/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qt_help_sk.qm
[106/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qt_hr.qm
[107/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qt_help_uk.qm
[108/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qt_help_zh_TW.qm
[109/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qt_it.qm
[110/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qt_gl.qm
[111/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qt_help_zh_CN.qm
[112/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qt_help_sl.qm
[113/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qt_hu.qm
[114/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qt_ja.qm
[115/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qt_ka.qm
[116/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qt_ko.qm
[117/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qt_pt_BR.qm
[118/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qt_nl.qm
[119/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qt_pl.qm
[120/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qt_lv.qm
[121/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qt_nn.qm
[122/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qt_sk.qm
[123/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qt_ru.qm
[124/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qt_tr.qm
[125/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qt_uk.qm
[126/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qt_zh_CN.qm
[127/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qt_lt.qm
[128/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtbase_ca.qm
[129/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qt_zh_TW.qm
[130/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtbase_da.qm
[131/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtbase_en.qm
[132/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtbase_ar.qm
[133/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qt_pt_PT.qm
[134/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qt_sv.qm
[135/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtbase_fr.qm
[136/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtbase_cs.qm
[137/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtbase_fi.qm
[138/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtbase_fa.qm
[139/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtbase_de.qm
[140/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtbase_bg.qm
[141/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtbase_es.qm
[142/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qt_sl.qm
[143/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtbase_gd.qm
[144/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtbase_hu.qm
[145/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtbase_he.qm
[146/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtbase_hr.qm
[147/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtbase_ja.qm
[148/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtbase_lv.qm
[149/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtbase_ka.qm
[150/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtbase_ko.qm
[151/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtbase_it.qm
[152/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtbase_sk.qm
[153/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtbase_ru.qm
[154/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtbase_pt_BR.qm
[155/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtbase_nl.qm
[156/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtbase_nn.qm
[157/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtbase_pl.qm
[158/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtbase_tr.qm
[159/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtconnectivity_bg.qm
[160/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtconnectivity_da.qm
[161/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtbase_uk.qm
[162/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtconnectivity_en.qm
[163/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtbase_zh_CN.qm
[164/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtconnectivity_de.qm
[165/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtconnectivity_hu.qm
[166/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtconnectivity_ca.qm
[167/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtconnectivity_es.qm
[168/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtconnectivity_ka.qm
[169/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtconnectivity_hr.qm
[170/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtconnectivity_uk.qm
[171/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtconnectivity_ko.qm
[172/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtconnectivity_ru.qm
[173/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtbase_zh_TW.qm
[174/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtconnectivity_tr.qm
[175/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtconnectivity_nl.qm
[176/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtconnectivity_pt_BR.qm
[177/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtconnectivity_zh_CN.qm
[178/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtdeclarative_da.qm
[179/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtconnectivity_pl.qm
[180/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtdeclarative_ar.qm
[181/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtdeclarative_ca.qm
[182/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtdeclarative_bg.qm
[183/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtdeclarative_hu.qm
[184/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtdeclarative_en.qm
[185/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtdeclarative_es.qm
[186/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtdeclarative_de.qm
[187/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtdeclarative_fa.qm
[188/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtdeclarative_fi.qm
[189/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtdeclarative_fr.qm
[190/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtdeclarative_hr.qm
[191/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtdeclarative_nl.qm
[192/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtdeclarative_ka.qm
[193/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtdeclarative_ko.qm
[194/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtdeclarative_ja.qm
[195/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtdeclarative_pl.qm
[196/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtdeclarative_nn.qm
[197/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtdeclarative_lv.qm
[198/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtdeclarative_zh_TW.qm
[199/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtdeclarative_pt_BR.qm
[200/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtdeclarative_ru.qm
[201/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtlocation_da.qm
[202/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtdeclarative_sk.qm
[203/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtdeclarative_zh_CN.qm
[204/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtdeclarative_tr.qm
[205/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtlocation_bg.qm
[206/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtdeclarative_uk.qm
[207/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtlocation_ca.qm
[208/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtlocation_de.qm
[209/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtlocation_en.qm
[210/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtlocation_fr.qm
[211/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtlocation_es.qm
[212/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtlocation_fi.qm
[213/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtlocation_ka.qm
[214/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtlocation_hr.qm
[215/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtlocation_hu.qm
[216/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtlocation_ko.qm
[217/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtlocation_pt_BR.qm
[218/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtlocation_nl.qm
[219/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtlocation_zh_CN.qm
[220/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtlocation_ru.qm
[221/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtlocation_uk.qm
[222/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtlocation_pl.qm
[223/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtmultimedia_en.qm
[224/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtmultimedia_ar.qm
[225/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtmultimedia_ca.qm
[226/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtlocation_tr.qm
[227/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtmultimedia_da.qm
[228/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtmultimedia_bg.qm
[229/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtmultimedia_es.qm
[230/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtmultimedia_cs.qm
[231/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtmultimedia_de.qm
[232/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtmultimedia_ja.qm
[233/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtmultimedia_fr.qm
[234/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtmultimedia_hr.qm
[235/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtmultimedia_fa.qm
[236/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtmultimedia_fi.qm
[237/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtmultimedia_hu.qm
[238/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtmultimedia_it.qm
[239/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtmultimedia_ka.qm
[240/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtmultimedia_nl.qm
[241/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtmultimedia_ko.qm
[242/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtmultimedia_nn.qm
[243/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtmultimedia_pl.qm
[244/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtmultimedia_pt_BR.qm
[245/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtmultimedia_ru.qm
[246/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtmultimedia_sk.qm
[247/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtserialport_ka.qm
[248/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtmultimedia_uk.qm
[249/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtmultimedia_zh_CN.qm
[250/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtmultimedia_zh_TW.qm
[251/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtserialport_de.qm
[252/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtserialport_es.qm
[253/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtserialport_ja.qm
[254/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtserialport_en.qm
[255/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtmultimedia_tr.qm
[256/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtserialport_uk.qm
[257/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtserialport_pl.qm
[258/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtserialport_ko.qm
[259/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtwebengine_ko.qm
[260/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtwebengine_en.qm
[261/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtserialport_ru.qm
[262/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtserialport_zh_CN.qm
[263/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtwebengine_ca.qm
[264/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtwebengine_pl.qm
[265/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtwebengine_es.qm
[266/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtwebengine_ka.qm
[267/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtwebengine_de.qm
[268/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtwebengine_ru.qm
[269/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtwebengine_uk.qm
[270/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtwebengine_zh_CN.qm
[271/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtwebsockets_en.qm
[272/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtwebsockets_ca.qm
[273/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtwebsockets_ka.qm
[274/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtwebsockets_es.qm
[275/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtwebsockets_fr.qm
[276/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtwebsockets_ja.qm
[277/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtwebsockets_de.qm
[278/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtwebsockets_ru.qm
[279/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtwebsockets_ko.qm
[280/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtwebsockets_pl.qm
[281/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtwebsockets_zh_CN.qm
[282/282] Generating ../../nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/qtwebsockets_uk.qm
Running phase: glibPreInstallPhase
@nix { "action": "setPhase", "phase": "glibPreInstallPhase" }
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
install flags: -j12 install
[0/1] Install the project...
-- Install configuration: "Release"
-- Installing: /nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/assistant_ar.qm
CMake Error at src/translations/cmake_install.cmake:54 (file):
  file INSTALL cannot copy file
  "/build/qttranslations-everywhere-src-6.9.0/build//nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/assistant_ar.qm"
  to
  "/nix/store/9z1bg1291zjp08cqiphrk5nzqkbd2dcs-qttranslations-6.9.0/translations/assistant_ar.qm":
  Permission denied.
Call Stack (most recent call first):
  src/cmake_install.cmake:47 (include)
  cmake_install.cmake:47 (include)


FAILED: CMakeFiles/install.util 
cd /build/qttranslations-everywhere-src-6.9.0/build && /nix/store/np45wjc61sy6d021dnrgyizga8f859k5-cmake-3.31.6/bin/cmake -P cmake_install.cmake
ninja: build stopped: subcommand failed.
```

### Additional context

Here is the package derivation itself (but why I'm building the x86-64 version while cross-building an aarch64 package?)
```
Derive([("debug","/nix/store/fljfqbyzkvh7hxsbygmrrc0spz6kkl42-qttranslations-6.9.0-debug","",""),("out","/nix/store/6p185p3rznv0jnwczhksm1qzrbsxfbzy-qttranslations-6.9.0","","")],[("/nix/store/4i1768j60krds7sl1g67qbsmsw9sj866-qttranslations-everywhere-src-6.9.0.tar.xz.drv",["out"]),("/nix/store/8cmvyvj88ad2kakidm0g92x34j2m8xpp-cmake-3.31.6.drv",["out"]),("/nix/store/d48yvx47hmfh54jhxfhkmda03d1j3lgb-stdenv-linux.drv",["out"]),("/nix/store/dwg6wqbz6z5wqzv6w2wl51bfxvcc1q36-ninja-1.12.1.drv",["out"]),("/nix/store/lkm0snkyz7ib0fcw7764vhn5s784v2zs-perl-5.40.0.drv",["out"]),("/nix/store/r4qqjsc1h2yp4gpg9p43dbb1cipk1x8p-qttools-6.9.0.drv",["dev"]),("/nix/store/vww0p1gbhbpkv7mmimx5n45asi3z2673-bash-5.2p37.drv",["out"])],["/nix/store/47y241wqdhac3jm5l7nv0x4975mb1975-separate-debug-info.sh","/nix/store/shkw4qm9qcw5sc5n1k5jznc83ny02r39-default-builder.sh","/nix/store/vj1c3wf9c11a0qs6p3ymfvrnsdgsdcbq-source-stdenv.sh"],"x86_64-linux","/nix/store/xg75pc4yyfd5n2fimhb98ps910q5lm5n-bash-5.2p37/bin/bash",["-e","/nix/store/vj1c3wf9c11a0qs6p3ymfvrnsdgsdcbq-source-stdenv.sh","/nix/store/shkw4qm9qcw5sc5n1k5jznc83ny02r39-default-builder.sh"],[("__structuredAttrs",""),("buildInputs",""),("builder","/nix/store/xg75pc4yyfd5n2fimhb98ps910q5lm5n-bash-5.2p37/bin/bash"),("cmakeFlags","-DCMAKE_SYSTEM_VERSION="),("configureFlags",""),("debug","/nix/store/fljfqbyzkvh7hxsbygmrrc0spz6kkl42-qttranslations-6.9.0-debug"),("depsBuildBuild",""),("depsBuildBuildPropagated",""),("depsBuildTarget",""),("depsBuildTargetPropagated",""),("depsHostHost",""),("depsHostHostPropagated",""),("depsTargetTarget",""),("depsTargetTargetPropagated",""),("doCheck",""),("doInstallCheck",""),("dontWrapQtApps","1"),("mesonFlags",""),("moveToDev",""),("name","qttranslations-6.9.0"),("nativeBuildInputs","/nix/store/kmch5shj6j8kywapycjwy02vsvc84j8v-qttools-6.9.0-dev /nix/store/np45wjc61sy6d021dnrgyizga8f859k5-cmake-3.31.6 /nix/store/lkz18nbbsz20ihv5yigql78bq5zr2ah4-ninja-1.12.1 /nix/store/5qdfjcprkg53mdiby8m2imk1pl63a78x-perl-5.40.0 /nix/store/47y241wqdhac3jm5l7nv0x4975mb1975-separate-debug-info.sh"),("out","/nix/store/6p185p3rznv0jnwczhksm1qzrbsxfbzy-qttranslations-6.9.0"),("outputs","out debug"),("patches",""),("pname","qttranslations"),("propagatedBuildInputs",""),("propagatedNativeBuildInputs",""),("separateDebugInfo","1"),("src","/nix/store/0sw6ynllmwan5jhbcz1hy73f7c0p5wni-qttranslations-everywhere-src-6.9.0.tar.xz"),("stdenv","/nix/store/zf280lsqj4562abhccwhwdpaswwhi9js-stdenv-linux"),("strictDeps",""),("system","x86_64-linux"),("version","6.9.0")])
```

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.25, NixOS, 24.11 (Vicuna), 24.11.20250502.bf3287d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.14`
 - nixpkgs: `/nix/store/f2rpl7fcvv9r0rbbdhwcisr98s5925a5-source`


### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/405691

From: "nerdbude" <post@nerbude.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] Changes as suggested in PR:
Date: Tue, 24 Jun 2025 08:38:19 +0000
Message-ID: <419494.patch.2be4bce69207@nixpkgs.nixlore.dev>
In-Reply-To: <419494@nixpkgs.nixlore.dev>
References: <419494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419494/commits/2be4bce692075f70c39d12ab4d3dfad8f94f813c
X-GitHub-Login: nerdbude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- formatted with nixfmt
- renaming package.nix
- remove comments
- remove duplicates
- apply new tree structure
---
 .../manual/release-notes/rl-2511.section.md   |  4 +-
 nixos/modules/programs/dsym.nix               | 76 ++++++++++++-------
 pkgs/by-name/ds/dsym/default.nix              | 35 ---------
 pkgs/by-name/ds/dsym/package.nix              | 37 +++++++++
 pkgs/tools/misc/dsym/default.nix              | 35 ---------
 pkgs/top-level/all-packages.nix               |  2 -
 6 files changed, 87 insertions(+), 102 deletions(-)
 delete mode 100644 pkgs/by-name/ds/dsym/default.nix
 create mode 100644 pkgs/by-name/ds/dsym/package.nix
 delete mode 100644 pkgs/tools/misc/dsym/default.nix

diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
index 978152a0ccba..8d7fabaf2d59 100644
--- a/nixos/doc/manual/release-notes/rl-2511.section.md
+++ b/nixos/doc/manual/release-notes/rl-2511.section.md
@@ -48,10 +48,12 @@
 
 - [SuiteNumérique Docs](https://github.com/suitenumerique/docs), a collaborative note taking, wiki and documentation web platform and alternative to Notion or Outline. Available as [services.lasuite-docs](#opt-services.lasuite-docs.enable).
 
-[dwl](https://codeberg.org/dwl/dwl), a compact, hackable compositor for Wayland based on wlroots. Available as [programs.dwl](#opt-programs.dwl.enable).
+- [dwl](https://codeberg.org/dwl/dwl), a compact, hackable compositor for Wayland based on wlroots. Available as [programs.dwl](#opt-programs.dwl.enable).
 
 - [mautrix-discord](https://github.com/mautrix/discord), a Matrix-Discord puppeting/relay bridge. Available as [services.mautrix-discord](#opt-services.mautrix-discord.enable).
 
+- [dsym](https://github.com/nerdbude/dsym), a small lightweight dotfile manager written in Python. Available as [programs.dsym](#opt-programs.dsym.enable).
+
 ## Backward Incompatibilities {#sec-release-25.11-incompatibilities}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/nixos/modules/programs/dsym.nix b/nixos/modules/programs/dsym.nix
index 89f970e16a6a..153b647f078f 100644
--- a/nixos/modules/programs/dsym.nix
+++ b/nixos/modules/programs/dsym.nix
@@ -1,50 +1,68 @@
-{ config, lib, pkgs, ... }:
-
-with lib;
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
 
 let
   cfg = config.programs.dsym;
-in {
-  ###### OPTIONEN DEFINIEREN ######
+  iniFormat = pkgs.formats.ini { };
+
+in
+{
   options.programs.dsym = {
-    enable = mkEnableOption "Enable DSYM, a Python dotfile manager.";
+    enable = lib.mkEnableOption "DSYM, a Python dotfile manager.";
+
+    package = lib.mkOption {
+      type = lib.types.package;
+      default = pkgs.dsym;
+      defaultText = lib.literalExpression "pkgs.dsym";
+      description = "The dsym package to use";
+    };
 
-    machineName = mkOption {
-      type = types.str;
+    machineName = lib.mkOption {
+      type = lib.types.str;
       default = "my-machine";
       description = "A unique identifier for this machine.";
     };
 
-    dotfileRepo = mkOption {
-      type = types.str;
+    dotfileRepo = lib.mkOption {
+      type = lib.types.str;
       example = "https://github.com/username/dotfiles";
-      description = "The URL to your dotfile Git repository.";
+      description = "URL to your dotfile Git repository.";
     };
 
-    dotfilePath = mkOption {
-      type = types.path;
-      default = "/home/${config.users.users.${config.users.defaultUser}.name}/.config/";
+    dotfilePath = lib.mkOption {
+      type = lib.types.path;
+      default = { };
       description = "The local path to where your dotfiles are stored.";
     };
 
-    dsymPath = mkOption {
-      type = types.path;
-      default = "/home/${config.users.users.${config.users.defaultUser}.name}/dsym/";
+    dsymPath = lib.mkOption {
+      type = lib.types.path;
+      default = { };
       description = "The path where DSYM should operate or store data.";
     };
   };
 
-  ###### KONFIGURATION ERZEUGEN ######
-  config = mkIf cfg.enable {
-    environment.systemPackages = [ pkgs.dsym ];
-
-    environment.etc."dsym/config.ini".text = ''
-      [Settings]
-      machine_name = ${cfg.machineName}
-      dotfile_repo = ${cfg.dotfileRepo}
-      dotfile_path = ${cfg.dotfilePath}
-      dsym_path = ${cfg.dsymPath}
-    '';
+  config = lib.mkIf cfg.enable {
+    environment.systemPackages = [ cfg.package ];
+
+    environment.etc."dsym/config.ini".source = iniFormat.generate "dsym-config.ini" {
+      Settings = {
+      machine_name = cfg.machineName;
+      dotfile_repo = cfg.dotfileRepo;
+      dotfile_path = toString cfg.dotfilePath;
+      dsym_path = toString cfg.dsymPath;
+    };
   };
-}
+};
+
+meta.maintainers = with lib.maintainers; [
+
+  _0x17
 
+];
+
+}
diff --git a/pkgs/by-name/ds/dsym/default.nix b/pkgs/by-name/ds/dsym/default.nix
deleted file mode 100644
index 0f53227d1fab..000000000000
--- a/pkgs/by-name/ds/dsym/default.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{
-  lib,
-  python3,
-  fetchFromGitHub,
-}:
-
-python3.pkgs.buildPythonApplication rec {
-  pname = "dsym";
-  version = "1.0.3";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "nerdbude";
-    repo = "dsym";
-    rev = version;
-    hash = "sha256-rJHW0/odcav/3H7REBhMqKlORpsFdWJdO5pzowFhbDY=";
-  };
-
-  build-system = [
-    python3.pkgs.setuptools
-    python3.pkgs.wheel
-  ];
-
-  pythonImportsCheck = [
-    "dsym"
-  ];
-
-  meta = {
-    description = "Manage your dotfiles";
-    homepage = "https://github.com/nerdbude/dsym";
-    license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ 0x17 ];
-    mainProgram = "dsym";
-  };
-}
diff --git a/pkgs/by-name/ds/dsym/package.nix b/pkgs/by-name/ds/dsym/package.nix
new file mode 100644
index 000000000000..204cd034f425
--- /dev/null
+++ b/pkgs/by-name/ds/dsym/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  python3,
+  fetchFromGitHub,
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "dsym";
+  version = "1.0.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "nerdbude";
+    repo = "dsym";
+    rev = version;
+    hash = "sha256-rJHW0/odcav/3H7REBhMqKlORpsFdWJdO5pzowFhbDY=";
+  };
+
+  build-system = [
+    python3.pkgs.setuptools
+    python3.pkgs.wheel
+  ];
+
+  pythonImportsCheck = [
+    "dsym"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Manage your dotfiles using git";
+    homepage = "https://github.com/nerdbude/dsym";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ _0x17 ];
+    mainProgram = "dsym";
+  };
+}
diff --git a/pkgs/tools/misc/dsym/default.nix b/pkgs/tools/misc/dsym/default.nix
deleted file mode 100644
index 0f53227d1fab..000000000000
--- a/pkgs/tools/misc/dsym/default.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{
-  lib,
-  python3,
-  fetchFromGitHub,
-}:
-
-python3.pkgs.buildPythonApplication rec {
-  pname = "dsym";
-  version = "1.0.3";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "nerdbude";
-    repo = "dsym";
-    rev = version;
-    hash = "sha256-rJHW0/odcav/3H7REBhMqKlORpsFdWJdO5pzowFhbDY=";
-  };
-
-  build-system = [
-    python3.pkgs.setuptools
-    python3.pkgs.wheel
-  ];
-
-  pythonImportsCheck = [
-    "dsym"
-  ];
-
-  meta = {
-    description = "Manage your dotfiles";
-    homepage = "https://github.com/nerdbude/dsym";
-    license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ 0x17 ];
-    mainProgram = "dsym";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4131f1cbafff..0d612a728b67 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1172,8 +1172,6 @@ with pkgs;
 
   ronin = callPackage ../tools/security/ronin { };
 
-  dsym = callPackage ../tools/misc/dsym { };
-
   inherit (callPackage ../development/libraries/sdbus-cpp { }) sdbus-cpp sdbus-cpp_2;
 
   sdkmanager = with python3Packages; toPythonApplication sdkmanager;

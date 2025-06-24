From: "nerdbude" <post@nerbude.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] dsym: init at 1.0.3
Date: Tue, 24 Jun 2025 08:38:18 +0000
Message-ID: <419494.patch.11a0fb606a25@nixpkgs.nixlore.dev>
In-Reply-To: <419494@nixpkgs.nixlore.dev>
References: <419494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419494/commits/11a0fb606a25f729b2c76082d77d2509a99d9d8b
X-GitHub-Login: nerdbude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix  |  8 +++++
 nixos/modules/module-list.nix    |  1 +
 nixos/modules/programs/dsym.nix  | 50 ++++++++++++++++++++++++++++++++
 nixos/tests/dsym.nix             | 31 ++++++++++++++++++++
 pkgs/tools/misc/dsym/default.nix | 35 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix  |  2 ++
 6 files changed, 127 insertions(+)
 create mode 100644 nixos/modules/programs/dsym.nix
 create mode 100644 nixos/tests/dsym.nix
 create mode 100644 pkgs/tools/misc/dsym/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 155905edd383..2f7981b3a1de 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -96,18 +96,26 @@
     github = "0x120581f";
     githubId = 130835755;
   };
+<<<<<<< HEAD
 <<<<<<< HEAD
   _0x3f = {
 =======
   _0x17 = {
     email = "nixpkgs@nerdbude.com";
     matrix = "@0x17:kyb3r.space";
+=======
+  _0x17 = {
+    email = "nix@nerdbude.com";
+>>>>>>> 6311c8b5b0c4 (dsym: init at 1.0.3)
     name = "0x17";
     github = "nerdbude";
     githubId = 55981615;
   };
  _0x3f = {
+<<<<<<< HEAD
 >>>>>>> 926ca8ab1b58 (Add 0x17 to the maintainer list)
+=======
+>>>>>>> 6311c8b5b0c4 (dsym: init at 1.0.3)
     name = "0x3f";
     github = "0x3fiona";
     githubId = 178507884;
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 9e22b7f5f32b..52483ad4ed34 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -194,6 +194,7 @@
   ./programs/direnv.nix
   ./programs/dmrconfig.nix
   ./programs/droidcam.nix
+  ./programs/dsym.nix
   ./programs/dublin-traceroute.nix
   ./programs/ecryptfs.nix
   ./programs/environment.nix
diff --git a/nixos/modules/programs/dsym.nix b/nixos/modules/programs/dsym.nix
new file mode 100644
index 000000000000..89f970e16a6a
--- /dev/null
+++ b/nixos/modules/programs/dsym.nix
@@ -0,0 +1,50 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.programs.dsym;
+in {
+  ###### OPTIONEN DEFINIEREN ######
+  options.programs.dsym = {
+    enable = mkEnableOption "Enable DSYM, a Python dotfile manager.";
+
+    machineName = mkOption {
+      type = types.str;
+      default = "my-machine";
+      description = "A unique identifier for this machine.";
+    };
+
+    dotfileRepo = mkOption {
+      type = types.str;
+      example = "https://github.com/username/dotfiles";
+      description = "The URL to your dotfile Git repository.";
+    };
+
+    dotfilePath = mkOption {
+      type = types.path;
+      default = "/home/${config.users.users.${config.users.defaultUser}.name}/.config/";
+      description = "The local path to where your dotfiles are stored.";
+    };
+
+    dsymPath = mkOption {
+      type = types.path;
+      default = "/home/${config.users.users.${config.users.defaultUser}.name}/dsym/";
+      description = "The path where DSYM should operate or store data.";
+    };
+  };
+
+  ###### KONFIGURATION ERZEUGEN ######
+  config = mkIf cfg.enable {
+    environment.systemPackages = [ pkgs.dsym ];
+
+    environment.etc."dsym/config.ini".text = ''
+      [Settings]
+      machine_name = ${cfg.machineName}
+      dotfile_repo = ${cfg.dotfileRepo}
+      dotfile_path = ${cfg.dotfilePath}
+      dsym_path = ${cfg.dsymPath}
+    '';
+  };
+}
+
diff --git a/nixos/tests/dsym.nix b/nixos/tests/dsym.nix
new file mode 100644
index 000000000000..eeceac41b352
--- /dev/null
+++ b/nixos/tests/dsym.nix
@@ -0,0 +1,31 @@
+import ./make-test-python.nix ({ pkgs, ... }: {
+  name = "dsym";
+
+  nodes.machine = { config, pkgs, ... }: {
+    imports = [ "/home/null/GIT/nixpkgs/nixos/modules/programs/dsym.nix" ];
+
+    programs.dsym = {
+      enable = true;
+      machineName = "test-machine";
+      dotfileRepo = "https://github.com/example/dotfiles";
+      dotfilePath = "/home/testuser/.config/";
+      dsymPath = "/home/testuser/dsym/";
+    };
+
+    users.users.testuser = {
+      isNormalUser = true;
+      extraGroups = [ "wheel" ];
+      password = "test";
+    };
+  };
+
+  testScript = ''
+    machine.wait_for_unit("multi-user.target")
+    machine.succeed("test -f /etc/dsym/config.ini")
+    machine.succeed("grep 'machine_name = test-machine' /etc/dsym/config.ini")
+    machine.succeed("grep 'dotfile_repo = https://github.com/example/dotfiles' /etc/dsym/config.ini")
+    machine.succeed("grep 'dotfile_path = /home/testuser/.config/' /etc/dsym/config.ini")
+    machine.succeed("grep 'dsym_path = /home/testuser/dsym/' /etc/dsym/config.ini")
+  '';
+})
+
diff --git a/pkgs/tools/misc/dsym/default.nix b/pkgs/tools/misc/dsym/default.nix
new file mode 100644
index 000000000000..0f53227d1fab
--- /dev/null
+++ b/pkgs/tools/misc/dsym/default.nix
@@ -0,0 +1,35 @@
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
+  meta = {
+    description = "Manage your dotfiles";
+    homepage = "https://github.com/nerdbude/dsym";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ 0x17 ];
+    mainProgram = "dsym";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0d612a728b67..4131f1cbafff 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1172,6 +1172,8 @@ with pkgs;
 
   ronin = callPackage ../tools/security/ronin { };
 
+  dsym = callPackage ../tools/misc/dsym { };
+
   inherit (callPackage ../development/libraries/sdbus-cpp { }) sdbus-cpp sdbus-cpp_2;
 
   sdkmanager = with python3Packages; toPythonApplication sdkmanager;

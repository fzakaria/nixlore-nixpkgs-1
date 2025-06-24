From: "nerdbude" <post@nerbude.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] resolve merge conflicts
Date: Tue, 24 Jun 2025 08:38:21 +0000
Message-ID: <419494.patch.282b495860e8@nixpkgs.nixlore.dev>
In-Reply-To: <419494@nixpkgs.nixlore.dev>
References: <419494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419494/commits/282b495860e82d025bd8fb54b11e6c2b69624c22
X-GitHub-Login: nerdbude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               | 14 +----
 .../manual/release-notes/rl-2511.section.md   |  4 +-
 nixos/modules/programs/dsym.nix               | 16 ++---
 nixos/tests/dsym.nix                          | 58 ++++++++++---------
 pkgs/by-name/ds/dsym/package.nix              |  1 +
 result                                        |  1 +
 6 files changed, 43 insertions(+), 51 deletions(-)
 create mode 120000 result

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 2f7981b3a1de..5dd941a6734b 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -96,26 +96,14 @@
     github = "0x120581f";
     githubId = 130835755;
   };
-<<<<<<< HEAD
-<<<<<<< HEAD
-  _0x3f = {
-=======
   _0x17 = {
     email = "nixpkgs@nerdbude.com";
     matrix = "@0x17:kyb3r.space";
-=======
-  _0x17 = {
-    email = "nix@nerdbude.com";
->>>>>>> 6311c8b5b0c4 (dsym: init at 1.0.3)
     name = "0x17";
     github = "nerdbude";
     githubId = 55981615;
   };
- _0x3f = {
-<<<<<<< HEAD
->>>>>>> 926ca8ab1b58 (Add 0x17 to the maintainer list)
-=======
->>>>>>> 6311c8b5b0c4 (dsym: init at 1.0.3)
+  _0x3f = {
     name = "0x3f";
     github = "0x3fiona";
     githubId = 178507884;
diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
index 4c570ef707fa..8d7fabaf2d59 100644
--- a/nixos/doc/manual/release-notes/rl-2511.section.md
+++ b/nixos/doc/manual/release-notes/rl-2511.section.md
@@ -50,9 +50,7 @@
 
 - [dwl](https://codeberg.org/dwl/dwl), a compact, hackable compositor for Wayland based on wlroots. Available as [programs.dwl](#opt-programs.dwl.enable).
 
-[mautrix-discord](https://github.com/mautrix/discord), a Matrix-Discord puppeting/relay bridge. Available as [services.mautrix-discord](#opt-services.mautrix-discord.enable).
-
-[dsym](https://github.com/nerdbude/dsym), a small lightweight dotfile manager written in Python. Available as [programs.dsym](#opt-programs.dsym.enable).
+- [mautrix-discord](https://github.com/mautrix/discord), a Matrix-Discord puppeting/relay bridge. Available as [services.mautrix-discord](#opt-services.mautrix-discord.enable).
 
 - [dsym](https://github.com/nerdbude/dsym), a small lightweight dotfile manager written in Python. Available as [programs.dsym](#opt-programs.dsym.enable).
 
diff --git a/nixos/modules/programs/dsym.nix b/nixos/modules/programs/dsym.nix
index 153b647f078f..99121a5fa107 100644
--- a/nixos/modules/programs/dsym.nix
+++ b/nixos/modules/programs/dsym.nix
@@ -51,18 +51,18 @@ in
 
     environment.etc."dsym/config.ini".source = iniFormat.generate "dsym-config.ini" {
       Settings = {
-      machine_name = cfg.machineName;
-      dotfile_repo = cfg.dotfileRepo;
-      dotfile_path = toString cfg.dotfilePath;
-      dsym_path = toString cfg.dsymPath;
+        machine_name = cfg.machineName;
+        dotfile_repo = cfg.dotfileRepo;
+        dotfile_path = toString cfg.dotfilePath;
+        dsym_path = toString cfg.dsymPath;
+      };
     };
   };
-};
 
-meta.maintainers = with lib.maintainers; [
+  meta.maintainers = with lib.maintainers; [
 
-  _0x17
+    _0x17
 
-];
+  ];
 
 }
diff --git a/nixos/tests/dsym.nix b/nixos/tests/dsym.nix
index eeceac41b352..c3ec3ee98698 100644
--- a/nixos/tests/dsym.nix
+++ b/nixos/tests/dsym.nix
@@ -1,31 +1,35 @@
-import ./make-test-python.nix ({ pkgs, ... }: {
-  name = "dsym";
+import ./make-test-python.nix (
+  { pkgs, ... }:
+  {
+    name = "dsym";
 
-  nodes.machine = { config, pkgs, ... }: {
-    imports = [ "/home/null/GIT/nixpkgs/nixos/modules/programs/dsym.nix" ];
+    nodes.machine =
+      { config, pkgs, ... }:
+      {
+        imports = [ "/home/null/GIT/nixpkgs/nixos/modules/programs/dsym.nix" ];
 
-    programs.dsym = {
-      enable = true;
-      machineName = "test-machine";
-      dotfileRepo = "https://github.com/example/dotfiles";
-      dotfilePath = "/home/testuser/.config/";
-      dsymPath = "/home/testuser/dsym/";
-    };
+        programs.dsym = {
+          enable = true;
+          machineName = "test-machine";
+          dotfileRepo = "https://github.com/example/dotfiles";
+          dotfilePath = "/home/testuser/.config/";
+          dsymPath = "/home/testuser/dsym/";
+        };
 
-    users.users.testuser = {
-      isNormalUser = true;
-      extraGroups = [ "wheel" ];
-      password = "test";
-    };
-  };
-
-  testScript = ''
-    machine.wait_for_unit("multi-user.target")
-    machine.succeed("test -f /etc/dsym/config.ini")
-    machine.succeed("grep 'machine_name = test-machine' /etc/dsym/config.ini")
-    machine.succeed("grep 'dotfile_repo = https://github.com/example/dotfiles' /etc/dsym/config.ini")
-    machine.succeed("grep 'dotfile_path = /home/testuser/.config/' /etc/dsym/config.ini")
-    machine.succeed("grep 'dsym_path = /home/testuser/dsym/' /etc/dsym/config.ini")
-  '';
-})
+        users.users.testuser = {
+          isNormalUser = true;
+          extraGroups = [ "wheel" ];
+          password = "test";
+        };
+      };
 
+    testScript = ''
+      machine.wait_for_unit("multi-user.target")
+      machine.succeed("test -f /etc/dsym/config.ini")
+      machine.succeed("grep 'machine_name = test-machine' /etc/dsym/config.ini")
+      machine.succeed("grep 'dotfile_repo = https://github.com/example/dotfiles' /etc/dsym/config.ini")
+      machine.succeed("grep 'dotfile_path = /home/testuser/.config/' /etc/dsym/config.ini")
+      machine.succeed("grep 'dsym_path = /home/testuser/dsym/' /etc/dsym/config.ini")
+    '';
+  }
+)
diff --git a/pkgs/by-name/ds/dsym/package.nix b/pkgs/by-name/ds/dsym/package.nix
index 204cd034f425..776889f05a96 100644
--- a/pkgs/by-name/ds/dsym/package.nix
+++ b/pkgs/by-name/ds/dsym/package.nix
@@ -2,6 +2,7 @@
   lib,
   python3,
   fetchFromGitHub,
+  nix-update-script,
 }:
 
 python3.pkgs.buildPythonApplication rec {
diff --git a/result b/result
new file mode 120000
index 000000000000..45e2d83c7dbd
--- /dev/null
+++ b/result
@@ -0,0 +1 @@
+/nix/store/lrhfqx6rq8vmhpb0kbpad8hslsyvv5am-vm-test-run-dsym
\ No newline at end of file

From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] system-path: Deprecate `environment.defaultPackages` option
Date: Wed, 25 Oct 2023 07:33:37 +0000
Message-ID: <263295.patch.3080344bf32a@nixpkgs.nixlore.dev>
In-Reply-To: <263295@nixpkgs.nixlore.dev>
References: <263295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263295/commits/3080344bf32ab15492a2d6878da10ce0ee8e9f07
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

None of these tools are necessary for a minimal system.

Preparation for #263289.
---
 .../manual/release-notes/rl-2611.section.md   |  2 ++
 nixos/modules/config/system-path.nix          |  4 +++
 .../installer/cd-dvd/installation-cd-base.nix | 12 ++++---
 .../cd-dvd/installation-cd-graphical-base.nix | 31 +++++++++++--------
 nixos/tests/simple-container.nix              |  9 +++++-
 nixos/tests/simple-vm.nix                     |  4 ++-
 pkgs/test/nixos-functions/default.nix         |  3 ++
 7 files changed, 46 insertions(+), 19 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 5148a686195d..c0610b33a5bf 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -272,6 +272,8 @@
 
 - Support for the legacy U‐Boot image format has been removed from the initrd generators, as it is deprecated upstream and no longer used by any platform in Nixpkgs.
 
+- `environment.defaultPackages` is deprecated, which means the perl, rsync, and strace packages will not be installed by default in a future release. Set `environment.defaultPackages = [];` to avoid a warning about this change.
+
 - `services.pid-fan-controller` no longer provides deep configuration rewriting and adheres now fully to RFC42.
 
 - `strongSwan` has been updated to 6.1.0, which defaults to only accepts IKEv2 connections as responder.
diff --git a/nixos/modules/config/system-path.nix b/nixos/modules/config/system-path.nix
index c014f00da605..cab41a811112 100644
--- a/nixos/modules/config/system-path.nix
+++ b/nixos/modules/config/system-path.nix
@@ -3,6 +3,7 @@
 {
   config,
   lib,
+  options,
   pkgs,
   ...
 }:
@@ -224,5 +225,8 @@ in
       '';
     };
 
+    warnings =
+      lib.optional (config.environment.defaultPackages != [ ])
+        "`environment.defaultPackages` is set to a non-empty value in ${(lib.elemAt options.environment.defaultPackages.definitionsWithLocations 0).file}. It is highly recommended to set it to `[]`. The `environment.defaultPackages` option will be removed in a future release.";
   };
 }
diff --git a/nixos/modules/installer/cd-dvd/installation-cd-base.nix b/nixos/modules/installer/cd-dvd/installation-cd-base.nix
index 48aabadb16a8..62a07c7bd3de 100644
--- a/nixos/modules/installer/cd-dvd/installation-cd-base.nix
+++ b/nixos/modules/installer/cd-dvd/installation-cd-base.nix
@@ -46,10 +46,14 @@
       esac
     done
   '';
-
-  environment.defaultPackages = with pkgs; [
-    rsync
-  ];
+  environment = {
+    defaultPackages = [
+      # Temporary workaround for #263295/#263289
+    ];
+    systemPackages = with pkgs; [
+      rsync
+    ];
+  };
 
   programs.git.enable = lib.mkDefault true;
 
diff --git a/nixos/modules/installer/cd-dvd/installation-cd-graphical-base.nix b/nixos/modules/installer/cd-dvd/installation-cd-graphical-base.nix
index 37998c334e5f..900f35d00e4d 100644
--- a/nixos/modules/installer/cd-dvd/installation-cd-graphical-base.nix
+++ b/nixos/modules/installer/cd-dvd/installation-cd-graphical-base.nix
@@ -39,18 +39,23 @@
   # Enable plymouth
   boot.plymouth.enable = true;
 
-  environment.defaultPackages = with pkgs; [
-    # Include gparted for partitioning disks.
-    gparted
-
-    # Include some editors.
-    vim
-    nano
-
-    # Firefox for reading the manual.
-    firefox
-
-    mesa-demos
-  ];
+  environment = {
+    defaultPackages = [
+      # Temporary workaround for #263295/#263289
+    ];
+    systemPackages = with pkgs; [
+      # Include gparted for partitioning disks.
+      gparted
+
+      # Include some editors.
+      vim
+      nano
+
+      # Firefox for reading the manual.
+      firefox
+
+      mesa-demos
+    ];
+  };
 
 }
diff --git a/nixos/tests/simple-container.nix b/nixos/tests/simple-container.nix
index 5cd3478f3d40..5ee8bb112838 100644
--- a/nixos/tests/simple-container.nix
+++ b/nixos/tests/simple-container.nix
@@ -3,9 +3,16 @@
 
   containers = {
     machine = { pkgs, ... }: {
+      environment.defaultPackages = [
+        # Temporary workaround for #263295/#263289
+      ];
       users.users.root.packages = [ pkgs.hello ];
     };
-    noprofile = { };
+    noprofile = {
+      environment.defaultPackages = [
+        # Temporary workaround for #263295/#263289
+      ];
+    };
   };
 
   testScript = ''
diff --git a/nixos/tests/simple-vm.nix b/nixos/tests/simple-vm.nix
index 51fe6b596d29..1398c7417898 100644
--- a/nixos/tests/simple-vm.nix
+++ b/nixos/tests/simple-vm.nix
@@ -1,7 +1,9 @@
 {
   name = "simple-vm";
 
-  nodes.machine = { };
+  nodes.machine.environment.defaultPackages = [
+    # Temporary workaround for #263295/#263289
+  ];
 
   testScript = ''
     start_all()
diff --git a/pkgs/test/nixos-functions/default.nix b/pkgs/test/nixos-functions/default.nix
index f6c73a712607..30a60d4a48b7 100644
--- a/pkgs/test/nixos-functions/default.nix
+++ b/pkgs/test/nixos-functions/default.nix
@@ -25,6 +25,9 @@ lib.optionalAttrs (stdenv.hostPlatform.isLinux) (
   lib.recurseIntoAttrs {
     nixos-test =
       (pkgs.nixos {
+        environment.defaultPackages = [
+          # Temporary workaround for #263295/#263289
+        ];
         system.nixos = dummyVersioning;
         boot.loader.grub.enable = false;
         fileSystems."/" = {

From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] zfs: installer tests are x86 only
Date: Sat, 14 Jun 2025 03:03:15 +0000
Message-ID: <416579.patch.2f66fb6dd3b9@nixpkgs.nixlore.dev>
In-Reply-To: <416579@nixpkgs.nixlore.dev>
References: <416579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416579/commits/2f66fb6dd3b9593d193f90260b9e131842439683
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 06743bb459d23b0c0a20aa531f84a5cad5fbc630)
---
 pkgs/os-specific/linux/zfs/2_2.nix | 11 ++++++++---
 pkgs/os-specific/linux/zfs/2_3.nix | 11 ++++++++---
 2 files changed, 16 insertions(+), 6 deletions(-)

diff --git a/pkgs/os-specific/linux/zfs/2_2.nix b/pkgs/os-specific/linux/zfs/2_2.nix
index c92b39de1746..f32312ae3d80 100644
--- a/pkgs/os-specific/linux/zfs/2_2.nix
+++ b/pkgs/os-specific/linux/zfs/2_2.nix
@@ -2,6 +2,7 @@
   callPackage,
   lib,
   nixosTests,
+  stdenv,
   ...
 }@args:
 
@@ -15,9 +16,13 @@ callPackage ./generic.nix args {
   # this package should point to the latest release.
   version = "2.2.8";
 
-  tests = {
-    inherit (nixosTests.zfs) installer series_2_2;
-  };
+  tests =
+    {
+      inherit (nixosTests.zfs) series_2_2;
+    }
+    // lib.optionalAttrs stdenv.isx86_64 {
+      inherit (nixosTests.zfs) installer;
+    };
 
   maintainers = with lib.maintainers; [
     adamcstephens
diff --git a/pkgs/os-specific/linux/zfs/2_3.nix b/pkgs/os-specific/linux/zfs/2_3.nix
index 888b8fca79a0..e88b4c591594 100644
--- a/pkgs/os-specific/linux/zfs/2_3.nix
+++ b/pkgs/os-specific/linux/zfs/2_3.nix
@@ -2,6 +2,7 @@
   callPackage,
   lib,
   nixosTests,
+  stdenv,
   ...
 }@args:
 
@@ -15,9 +16,13 @@ callPackage ./generic.nix args {
   # this package should point to the latest release.
   version = "2.3.2";
 
-  tests = {
-    inherit (nixosTests.zfs) installer series_2_3;
-  };
+  tests =
+    {
+      inherit (nixosTests.zfs) series_2_3;
+    }
+    // lib.optionalAttrs stdenv.isx86_64 {
+      inherit (nixosTests.zfs) installer;
+    };
 
   maintainers = with lib.maintainers; [
     adamcstephens

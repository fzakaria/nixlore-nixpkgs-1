From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] changelog-d: Move out updateScript
Date: Sun, 19 Nov 2023 20:49:51 +0000
Message-ID: <268578.patch.be107d701a73@nixpkgs.nixlore.dev>
In-Reply-To: <268578@nixpkgs.nixlore.dev>
References: <268578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268578/commits/be107d701a73bc845ef447a1ce9d61539ce12ef5
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 25df0e640974599c813e9bb3e8a9fba28f79bd12)
---
 pkgs/by-name/ch/changelog-d/package.nix      | 13 +------------
 pkgs/by-name/ch/changelog-d/updateScript.nix | 12 ++++++++++++
 2 files changed, 13 insertions(+), 12 deletions(-)
 create mode 100644 pkgs/by-name/ch/changelog-d/updateScript.nix

diff --git a/pkgs/by-name/ch/changelog-d/package.nix b/pkgs/by-name/ch/changelog-d/package.nix
index c855beca0fe2..444e6de23357 100644
--- a/pkgs/by-name/ch/changelog-d/package.nix
+++ b/pkgs/by-name/ch/changelog-d/package.nix
@@ -1,10 +1,8 @@
 {
-  cabal2nix,
   callPackage,
   lib,
   haskell,
   haskellPackages,
-  writeShellApplication,
 }:
 
 let
@@ -16,16 +14,7 @@ let
 
     version = oldAttrs.version + "-git-${lib.strings.substring 0 7 oldAttrs.src.rev}";
 
-    passthru.updateScript = lib.getExe (writeShellApplication {
-      name = "update-changelog-d";
-      runtimeInputs = [
-        cabal2nix
-      ];
-      text = ''
-        cd pkgs/development/misc/haskell/changelog-d
-        cabal2nix https://codeberg.org/fgaz/changelog-d >changelog-d.nix
-      '';
-    });
+    passthru.updateScript = lib.getExe (callPackage ./updateScript.nix { });
     passthru.tests = {
       basic = callPackage ./tests/basic.nix { changelog-d = finalAttrs.finalPackage; };
     };
diff --git a/pkgs/by-name/ch/changelog-d/updateScript.nix b/pkgs/by-name/ch/changelog-d/updateScript.nix
new file mode 100644
index 000000000000..7ef55f57f4cf
--- /dev/null
+++ b/pkgs/by-name/ch/changelog-d/updateScript.nix
@@ -0,0 +1,12 @@
+{ writeShellApplication, cabal2nix }:
+
+writeShellApplication {
+  name = "update-changelog-d";
+  runtimeInputs = [
+    cabal2nix
+  ];
+  text = ''
+    cd pkgs/development/misc/haskell/changelog-d
+    cabal2nix https://codeberg.org/fgaz/changelog-d >changelog-d.nix
+  '';
+}

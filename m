From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] changelog-d: init
Date: Sun, 19 Nov 2023 20:49:48 +0000
Message-ID: <268578.patch.9a1fc97de4b2@nixpkgs.nixlore.dev>
In-Reply-To: <268578@nixpkgs.nixlore.dev>
References: <268578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268578/commits/9a1fc97de4b20e6506b8b289bb33d7bb13f7af57
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Move the overrides to top-level (pkgs/by-name).

(cherry picked from commit 2e1a0993183796f2beb47d413da25742c865a4b7)
---
 pkgs/by-name/ch/changelog-d/package.nix       | 62 +++++++++++++++++++
 .../haskell-modules/non-hackage-packages.nix  |  2 +-
 .../misc/haskell/changelog-d/default.nix      | 51 ---------------
 3 files changed, 63 insertions(+), 52 deletions(-)
 create mode 100644 pkgs/by-name/ch/changelog-d/package.nix
 delete mode 100644 pkgs/development/misc/haskell/changelog-d/default.nix

diff --git a/pkgs/by-name/ch/changelog-d/package.nix b/pkgs/by-name/ch/changelog-d/package.nix
new file mode 100644
index 000000000000..770673714475
--- /dev/null
+++ b/pkgs/by-name/ch/changelog-d/package.nix
@@ -0,0 +1,62 @@
+{
+  cabal2nix,
+  lib,
+  haskell,
+  haskellPackages,
+  runCommand,
+  writeShellApplication,
+}:
+
+let
+  hsPkg = haskellPackages.changelog-d;
+
+  haskellModifications = x: x;
+
+  mkDerivationOverrides = finalAttrs: oldAttrs: {
+
+    version = oldAttrs.version + "-git-${lib.strings.substring 0 7 oldAttrs.src.rev}";
+
+    passthru.updateScript = lib.getExe (writeShellApplication {
+      name = "update-changelog-d";
+      runtimeInputs = [
+        cabal2nix
+      ];
+      text = ''
+        cd pkgs/development/misc/haskell/changelog-d
+        cabal2nix https://codeberg.org/fgaz/changelog-d >changelog-d.nix
+      '';
+    });
+    passthru.tests = {
+      basic = runCommand "changelog-d-basic-test" {
+          nativeBuildInputs = [ finalAttrs.finalPackage ];
+        } ''
+          mkdir changelogs
+          cat > changelogs/config <<EOF
+          organization: NixOS
+          repository: boondoggle
+          EOF
+          cat > changelogs/a <<EOF
+          synopsis: Support numbers with incrementing base-10 digits
+          issues: #1234
+          description: {
+          This didn't work before.
+          }
+          EOF
+          changelog-d changelogs >$out
+          cat -n $out
+          echo Checking the generated output
+          set -x
+          grep -F 'Support numbers with incrementing base-10 digits' $out >/dev/null
+          grep -F 'https://github.com/NixOS/boondoggle/issues/1234' $out >/dev/null
+          set +x
+        '';
+    };
+
+    meta = oldAttrs.meta // {
+      homepage = "https://codeberg.org/fgaz/changelog-d";
+      maintainers = [ lib.maintainers.roberth ];
+    };
+
+  };
+in
+  (haskellModifications hsPkg).overrideAttrs mkDerivationOverrides
diff --git a/pkgs/development/haskell-modules/non-hackage-packages.nix b/pkgs/development/haskell-modules/non-hackage-packages.nix
index f5831ed3c7ab..135c16516469 100644
--- a/pkgs/development/haskell-modules/non-hackage-packages.nix
+++ b/pkgs/development/haskell-modules/non-hackage-packages.nix
@@ -7,7 +7,7 @@
 # files.
 self: super: {
 
-  changelog-d = self.callPackage ../misc/haskell/changelog-d {};
+  changelog-d = self.callPackage ../misc/haskell/changelog-d/changelog-d.nix {};
 
   dconf2nix = self.callPackage ../tools/haskell/dconf2nix/dconf2nix.nix { };
 
diff --git a/pkgs/development/misc/haskell/changelog-d/default.nix b/pkgs/development/misc/haskell/changelog-d/default.nix
deleted file mode 100644
index e4ba565808cf..000000000000
--- a/pkgs/development/misc/haskell/changelog-d/default.nix
+++ /dev/null
@@ -1,51 +0,0 @@
-{ callPackage
-, lib
-, pkgs
-}:
-
-(callPackage ./changelog-d.nix { }).overrideAttrs (finalAttrs: oldAttrs: {
-
-  version = oldAttrs.version + "-git-${lib.strings.substring 0 7 oldAttrs.src.rev}";
-
-  passthru.updateScript = lib.getExe (pkgs.writeShellApplication {
-    name = "update-changelog-d";
-    runtimeInputs = [
-      pkgs.cabal2nix
-    ];
-    text = ''
-      cd pkgs/development/misc/haskell/changelog-d
-      cabal2nix https://codeberg.org/fgaz/changelog-d >changelog-d.nix
-    '';
-  });
-  passthru.tests = {
-    basic = pkgs.runCommand "changelog-d-basic-test" {
-        nativeBuildInputs = [ finalAttrs.finalPackage ];
-      } ''
-        mkdir changelogs
-        cat > changelogs/config <<EOF
-        organization: NixOS
-        repository: boondoggle
-        EOF
-        cat > changelogs/a <<EOF
-        synopsis: Support numbers with incrementing base-10 digits
-        issues: #1234
-        description: {
-        This didn't work before.
-        }
-        EOF
-        changelog-d changelogs >$out
-        cat -n $out
-        echo Checking the generated output
-        set -x
-        grep -F 'Support numbers with incrementing base-10 digits' $out >/dev/null
-        grep -F 'https://github.com/NixOS/boondoggle/issues/1234' $out >/dev/null
-        set +x
-      '';
-  };
-
-  meta = oldAttrs.meta // {
-    homepage = "https://codeberg.org/fgaz/changelog-d";
-    maintainers = [ lib.maintainers.roberth ];
-  };
-
-})

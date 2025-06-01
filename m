From: "DaniD3v" <sch220233@spengergasse.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/15] sddm: package the bundled themes
Date: Sun, 01 Jun 2025 10:45:40 +0000
Message-ID: <412905.patch.57a472466220@nixpkgs.nixlore.dev>
In-Reply-To: <412905@nixpkgs.nixlore.dev>
References: <412905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412905/commits/57a472466220b90253211e41356fa788f269b374
X-GitHub-Login: DaniD3v
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`themePackage` needs a package, so sddm's own themes are exposed as
`sddm.themes.<name>`, built with buildSddmThemePackage.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../display-managers/sddm/default.nix         |  2 +-
 .../display-managers/sddm/unwrapped.nix       | 59 ++++++++++++++++++-
 2 files changed, 59 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/display-managers/sddm/default.nix b/pkgs/applications/display-managers/sddm/default.nix
index c36e7ee6325c..d32803fe471e 100644
--- a/pkgs/applications/display-managers/sddm/default.nix
+++ b/pkgs/applications/display-managers/sddm/default.nix
@@ -18,7 +18,7 @@ runCommand "sddm-wrapped"
 
     passthru = {
       unwrapped = sddm-unwrapped;
-      inherit (sddm-unwrapped.passthru) tests;
+      inherit (sddm-unwrapped.passthru) tests themes;
     };
 
     meta = sddm-unwrapped.meta;
diff --git a/pkgs/applications/display-managers/sddm/unwrapped.nix b/pkgs/applications/display-managers/sddm/unwrapped.nix
index 9c855d4745b1..3a80616ab930 100644
--- a/pkgs/applications/display-managers/sddm/unwrapped.nix
+++ b/pkgs/applications/display-managers/sddm/unwrapped.nix
@@ -17,6 +17,7 @@
   xkeyboard-config,
   nixosTests,
   docutils,
+  buildSddmThemePackage,
 }:
 let
   isQt6 = lib.versions.major qtbase.version == "6";
@@ -119,7 +120,63 @@ stdenv.mkDerivation (finalAttrs: {
     done
   '';
 
-  passthru.tests = { inherit (nixosTests) sddm; };
+  passthru = {
+    tests = { inherit (nixosTests) sddm; };
+
+    themes =
+      let
+        mkTheme =
+          {
+            name,
+            src,
+            license,
+          }:
+          buildSddmThemePackage {
+            pname = "sddm-theme-${name}";
+            inherit (finalAttrs) version;
+
+            inherit src;
+            configPath = "theme.conf";
+
+            # Without a QtVersion, sddm starts the Qt5 greeter for these themes
+            postPatch = ''
+              sed -i '/^\[SddmGreeterTheme\]/a QtVersion=${lib.versions.major qtbase.version}' metadata.desktop
+            '';
+
+            meta = {
+              description = "${name} theme for SDDM";
+              inherit (finalAttrs.meta) homepage maintainers;
+              inherit license;
+            };
+          };
+      in
+      {
+        elarun = mkTheme {
+          name = "elarun";
+          src = "${finalAttrs.finalPackage}/share/sddm/themes/elarun";
+          license = lib.licenses.gpl2Plus;
+        };
+        maldives = mkTheme {
+          name = "maldives";
+          src = "${finalAttrs.finalPackage}/share/sddm/themes/maldives";
+          license = lib.licenses.cc-by-sa-30;
+        };
+        maya = mkTheme {
+          name = "maya";
+          src = "${finalAttrs.finalPackage}/share/sddm/themes/maya";
+          license = with lib.licenses; [
+            mit
+            cc-by-40
+            asl20
+          ];
+        };
+        maui = mkTheme {
+          name = "maui";
+          src = "${finalAttrs.src}/src/greeter/theme";
+          license = lib.licenses.cc-by-sa-30;
+        };
+      };
+  };
 
   meta = {
     description = "QML based X11 display manager";

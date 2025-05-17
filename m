From: "Nathan Regner" <nathanregner@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] super-slicer-beta: 2.5.60.0 -> 2.7.61.6
Date: Sat, 17 May 2025 06:27:36 +0000
Message-ID: <407822.patch.5a50ef2bbb8c@nixpkgs.nixlore.dev>
In-Reply-To: <407822@nixpkgs.nixlore.dev>
References: <407822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407822/commits/5a50ef2bbb8cdda6dba32ab6824df11bf9cec153
X-GitHub-Login: nathanregner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/prusa-slicer/super-slicer.nix        | 47 ++++++++++++-------
 1 file changed, 30 insertions(+), 17 deletions(-)

diff --git a/pkgs/applications/misc/prusa-slicer/super-slicer.nix b/pkgs/applications/misc/prusa-slicer/super-slicer.nix
index 0e7114cc787f..4435ecf6d967 100644
--- a/pkgs/applications/misc/prusa-slicer/super-slicer.nix
+++ b/pkgs/applications/misc/prusa-slicer/super-slicer.nix
@@ -22,21 +22,44 @@ let
     ./super-slicer-use-boost186.patch
   ];
 
+  wxGTK31-prusa = wxGTK31.overrideAttrs (old: {
+    pname = "wxwidgets-prusa3d-patched";
+    version = "3.1.4";
+    src = fetchFromGitHub {
+      owner = "prusa3d";
+      repo = "wxWidgets";
+      rev = "489f6118256853cf5b299d595868641938566cdb";
+      hash = "sha256-xGL5I2+bPjmZGSTYe1L7VAmvLHbwd934o/cxg9baEvQ=";
+      fetchSubmodules = true;
+    };
+  });
+
   versions = {
     stable = {
       version = "2.5.59.13";
       hash = "sha256-FkoGcgVoBeHSZC3W5y30TBPmPrWnZSlO66TgwskgqAU=";
       inherit patches;
+      overrides = {
+        wxGTK-override = wxGTK31-prusa;
+      };
     };
     latest = {
       version = "2.5.59.13";
       hash = "sha256-FkoGcgVoBeHSZC3W5y30TBPmPrWnZSlO66TgwskgqAU=";
       inherit patches;
+      overrides = {
+        wxGTK-override = wxGTK31-prusa;
+      };
     };
     beta = {
-      version = "2.5.60.0";
-      hash = "sha256-dDRK07SatLLhuoc2fJKbHUwAofRRvBUoXWO61W2blFM=";
-      inherit patches;
+      version = "2.7.61.6";
+      hash = "sha256-j9er2/z4jl04HI6aOMJ6YCXwhZ6qEhgMJjW117cLnz0=";
+      # this can be removed once prusa-slicer natively supports WayLand
+      # https://github.com/prusa3d/PrusaSlicer/issues/8284
+      # https://github.com/prusa3d/PrusaSlicer/pull/13307
+      # https://gitlab.archlinux.org/schiele/prusa-slicer/-/blob/d839bb84345c0f3ab3eb151a5777f0ca85b5f318/allow_wayland.patch
+      # https://gitlab.archlinux.org/archlinux/packaging/packages/prusa-slicer/-/issues/3
+      patches = [ ./super-slicer-allow-wayland.patch ];
     };
   };
 
@@ -44,7 +67,8 @@ let
     {
       version,
       hash,
-      patches,
+      patches ? [ ],
+      ...
     }:
     super: {
       inherit version pname patches;
@@ -115,23 +139,12 @@ let
       passthru = allVersions;
 
     };
-  wxGTK31-prusa = wxGTK31.overrideAttrs (old: {
-    pname = "wxwidgets-prusa3d-patched";
-    version = "3.1.4";
-    src = fetchFromGitHub {
-      owner = "prusa3d";
-      repo = "wxWidgets";
-      rev = "489f6118256853cf5b299d595868641938566cdb";
-      hash = "sha256-xGL5I2+bPjmZGSTYe1L7VAmvLHbwd934o/cxg9baEvQ=";
-      fetchSubmodules = true;
-    };
-  });
   prusa-slicer-deps-override = prusa-slicer.override {
-    wxGTK-override = wxGTK31-prusa;
     opencascade-override = opencascade-occt_7_6;
   };
   allVersions = builtins.mapAttrs (
-    _name: version: (prusa-slicer-deps-override.overrideAttrs (override version))
+    _name: version:
+    (prusa-slicer-deps-override.override (version.overrides or { })).overrideAttrs (override version)
   ) versions;
 in
 allVersions.stable

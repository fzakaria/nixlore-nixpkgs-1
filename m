From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gdcm: 3.0.25 -> 3.0.26
Date: Sat, 05 Jul 2025 03:58:27 +0000
Message-ID: <422597.patch.b43b36e1fcbb@nixpkgs.nixlore.dev>
In-Reply-To: <422597@nixpkgs.nixlore.dev>
References: <422597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422597/commits/b43b36e1fcbb2ace67788c9605ebbc8905d8fba3
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gdcm/default.nix | 24 ++++++++++-----------
 1 file changed, 12 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/libraries/gdcm/default.nix b/pkgs/development/libraries/gdcm/default.nix
index e034c3a52c2d..8dc4a4da0680 100644
--- a/pkgs/development/libraries/gdcm/default.nix
+++ b/pkgs/development/libraries/gdcm/default.nix
@@ -18,15 +18,15 @@
   ctestCheckHook,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = if enablePython then "python-gdcm" else "gdcm";
-  version = "3.0.25";
+  version = "3.0.26";
 
   src = fetchFromGitHub {
     owner = "malaterre";
     repo = "GDCM";
-    tag = "v${version}";
-    hash = "sha256-PYVVlSqeAZCWvnWPqqWGQIWatMfPYqnrXc7cqi8UseU=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-GuTxFgK5nfP4l36uqSOMrOkiwTi/T2ywcLh4LDNkKsI=";
   };
 
   patches =
@@ -86,8 +86,8 @@ stdenv.mkDerivation rec {
   postInstall = lib.optionalString enablePython ''
     substitute \
       ${./python_gdcm.egg-info} \
-      $out/${python.sitePackages}/python_gdcm-${version}.egg-info \
-      --subst-var-by GDCM_VER "${version}"
+      $out/${python.sitePackages}/python_gdcm-${finalAttrs.version}.egg-info \
+      --subst-var-by GDCM_VER "${finalAttrs.version}"
   '';
 
   disabledTests =
@@ -117,18 +117,18 @@ stdenv.mkDerivation rec {
   # note that when the test data is available to the build via `fetchSubmodules = true`,
   # a number of additional but much slower tests are enabled
 
-  meta = with lib; {
+  meta = {
     description = "Grassroots cross-platform DICOM implementation";
     longDescription = ''
       Grassroots DICOM (GDCM) is an implementation of the DICOM standard designed to be open source so that researchers may access clinical data directly.
       GDCM includes a file format definition and a network communications protocol, both of which should be extended to provide a full set of tools for a researcher or small medical imaging vendor to interface with an existing medical database.
     '';
-    homepage = "https://gdcm.sourceforge.net/";
-    license = with licenses; [
+    homepage = "https://gdcm.sourceforge.net";
+    license = with lib.licenses; [
       bsd3
       asl20
     ];
-    maintainers = with maintainers; [ tfmoraes ];
-    platforms = platforms.all;
+    maintainers = with lib.maintainers; [ tfmoraes ];
+    platforms = lib.platforms.all;
   };
-}
+})

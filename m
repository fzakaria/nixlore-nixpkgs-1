From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.home-assistant-chip-wheels: 2024.9.0 -> 2024.11.0
Date: Sat, 23 Nov 2024 02:17:46 +0000
Message-ID: <358293.patch.f2e2829a190c@nixpkgs.nixlore.dev>
In-Reply-To: <358293@nixpkgs.nixlore.dev>
References: <358293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358293/commits/f2e2829a190c684f42d74b0fffaf36d84b6f0d11
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/home-assistant-libs/chip-wheels/releases/tag/2024.11.0

Use the correct interpreter version relative to the package set.
---
 .../home-assistant-chip-wheels/default.nix         | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/home-assistant-chip-wheels/default.nix b/pkgs/development/python-modules/home-assistant-chip-wheels/default.nix
index 469905525324..03f0aa6725ca 100644
--- a/pkgs/development/python-modules/home-assistant-chip-wheels/default.nix
+++ b/pkgs/development/python-modules/home-assistant-chip-wheels/default.nix
@@ -1,4 +1,5 @@
 {
+  aiohttp,
   appdirs,
   appnope,
   black,
@@ -42,7 +43,7 @@
   pylint,
   pyperclip,
   pyserial,
-  python3,
+  python,
   python-daemon,
   pyyaml,
   requests,
@@ -68,14 +69,14 @@
 
 stdenv.mkDerivation rec {
   pname = "home-assistant-chip-wheels";
-  version = "2024.9.0";
+  version = "2024.11.0";
   src = fetchFromGitHub {
     owner = "home-assistant-libs";
     repo = "chip-wheels";
     rev = version;
     fetchSubmodules = false;
     leaveDotGit = true;
-    hash = "sha256-T0G6mxb/5wFOxPLL92Ay34oP+9Xvk9w0YV9VSzWJuzw=";
+    hash = "sha256-5sAznU/GdiVTtA46oQKqUpxAaIRr5NeCNlI2IzDLb1c=";
     postFetch = ''
       cd $out
       # Download connectedhomeip.
@@ -85,7 +86,7 @@ stdenv.mkDerivation rec {
 
       # Initialize only necessary submodules.
       cd connectedhomeip
-      ${python3}/bin/python3 scripts/checkout_submodules.py --platform linux --shallow
+      ${python.interpreter} scripts/checkout_submodules.py --platform linux --shallow
 
       # Keep the output deterministic.
       cd $out
@@ -105,7 +106,7 @@ stdenv.mkDerivation rec {
     zap-chip
     # gdbus-codegen
     glib
-    python3
+    python
     # dependencies of build scripts
     click
     jinja2
@@ -169,6 +170,7 @@ stdenv.mkDerivation rec {
   env.PIP_FIND_LINKS =
     let
       dependencies = [
+        aiohttp
         appdirs
         appnope
         black
@@ -254,7 +256,7 @@ stdenv.mkDerivation rec {
     ''chip_config_memory_debug_dmalloc=false''
     ''chip_mdns="minimal"''
     ''chip_minmdns_default_policy="libnl"''
-    ''chip_python_version="${lib.versions.majorMinor python3.version}"''
+    ''chip_python_version="${lib.versions.majorMinor python.version}"''
     ''chip_python_platform_tag="any"''
     ''chip_python_package_prefix="home-assistant-chip"''
     ''custom_toolchain="custom"''

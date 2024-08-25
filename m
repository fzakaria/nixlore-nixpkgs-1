From: "jopejoe1" <johannes@joens.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 008/100] aspellDicts: expose pname and version
Date: Sun, 25 Aug 2024 21:13:20 +0000
Message-ID: <337340.patch.7a0ebd3abc3d@nixpkgs.nixlore.dev>
In-Reply-To: <337340@nixpkgs.nixlore.dev>
References: <337340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337340/commits/7a0ebd3abc3d614977ea029186a311a32f3e8d1b
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/aspell/dictionaries.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/aspell/dictionaries.nix b/pkgs/development/libraries/aspell/dictionaries.nix
index 60f11fd23d84..5958d23e2f26 100644
--- a/pkgs/development/libraries/aspell/dictionaries.nix
+++ b/pkgs/development/libraries/aspell/dictionaries.nix
@@ -37,7 +37,7 @@ let
     {shortName, fullName, ...}@args:
 
     stdenv.mkDerivation ({
-      name = "aspell-dict-${shortName}";
+      pname = "aspell-dict-${shortName}";
 
       strictDeps = true;
 
@@ -59,7 +59,7 @@ let
   buildOfficialDict =
     {language, version, filename, fullName, sha256, ...}@args:
     let buildArgs = {
-      shortName = "${language}-${version}";
+      shortName = "${language}";
 
       src = fetchurl {
         url = "mirror://gnu/aspell/dict/${language}/${filename}-${language}-${version}.tar.bz2";
@@ -1041,6 +1041,7 @@ in rec {
   en-computers = buildTxtDict {
     shortName = "en-computers";
     fullName = "English Computer Jargon";
+    version = "0";
 
     src = fetchurl {
       url = "https://mrsatterly.com/computer.dic";
@@ -1065,6 +1066,7 @@ in rec {
   en-science = buildTxtDict {
     shortName = "en-science";
     fullName = "English Scientific Jargon";
+    version = "0-unstable-2015-07-27";
 
     src1 = fetchurl {
       url = "https://web.archive.org/web/20180806094650if_/http://jpetrie.net/wp-content/uploads/custom_scientific_US.txt";

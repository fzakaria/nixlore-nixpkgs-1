From: "Silvan Mosberger" <silvan.mosberger@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] neoload: Only check license on drvPath/outPath
Date: Fri, 22 Dec 2023 19:44:45 +0000
Message-ID: <276120.patch.af8c42bb6df8@nixpkgs.nixlore.dev>
In-Reply-To: <276120@nixpkgs.nixlore.dev>
References: <276120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276120/commits/af8c42bb6df8d8744b23049a5ee6e75f4a68aa44
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Makes the top-level attribute itself evaluate, allowing querying of metadata and
co.
---
 pkgs/development/tools/neoload/default.nix | 20 ++++++++++++--------
 1 file changed, 12 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/tools/neoload/default.nix b/pkgs/development/tools/neoload/default.nix
index b7e927dbfd07..0861c373b3eb 100644
--- a/pkgs/development/tools/neoload/default.nix
+++ b/pkgs/development/tools/neoload/default.nix
@@ -5,12 +5,6 @@
 # This can be fixed by setting a different WM name:
 # http://www.haskell.org/haskellwiki/Xmonad/Frequently_asked_questions#Using_SetWMName
 
-if !licenseAccepted then throw ''
-    You have to accept the neoload EULA at
-    https://www.neotys.com/documents/legal/eula/neoload/eula_en.html
-    by setting nixpkgs config option 'neoload.accept_license = true';
-  ''
-else assert licenseAccepted;
 
 # the installer is very picky and demands 1.7.0.07
 let dotInstall4j = path: writeTextFile { name = "dot-install4j"; text = ''
@@ -30,7 +24,17 @@ let dotInstall4j = path: writeTextFile { name = "dot-install4j"; text = ''
       sys.symlinkDir=INSTALLDIR/bin
     ''; };
 
-in stdenv.mkDerivation rec {
+in
+# This will check the license only when evaluating drvPath or outPath
+lib.extendDerivation (
+  if !licenseAccepted then throw ''
+      You have to accept the neoload EULA at
+      https://www.neotys.com/documents/legal/eula/neoload/eula_en.html
+      by setting nixpkgs config option 'neoload.accept_license = true';
+    ''
+  else true
+) {}
+(stdenv.mkDerivation rec {
   pname = "neoload";
   version = "4.1.4";
 
@@ -94,4 +98,4 @@ in stdenv.mkDerivation rec {
     maintainers = [ lib.maintainers.bluescreen303 ];
     platforms = [ "i686-linux" "x86_64-linux" ];
   };
-}
+})

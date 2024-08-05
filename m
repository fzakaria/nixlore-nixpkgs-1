From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] alloy5: modernise
Date: Mon, 05 Aug 2024 11:21:08 +0000
Message-ID: <332460.patch.01bda1092fc5@nixpkgs.nixlore.dev>
In-Reply-To: <332460@nixpkgs.nixlore.dev>
References: <332460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332460/commits/01bda1092fc5d7c9041bcc6b2f617cece73cc6c5
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/alloy/default.nix | 65 ++++++++++++++----------
 1 file changed, 37 insertions(+), 28 deletions(-)

diff --git a/pkgs/development/tools/alloy/default.nix b/pkgs/development/tools/alloy/default.nix
index 37b2fd6a76c8..f0370fd4812f 100644
--- a/pkgs/development/tools/alloy/default.nix
+++ b/pkgs/development/tools/alloy/default.nix
@@ -1,40 +1,48 @@
-{ lib, stdenv, fetchurl, jre, makeWrapper, makeDesktopItem }:
+{ lib, stdenvNoCC, fetchurl, jre, makeWrapper, makeDesktopItem, copyDesktopItems }:
 
-let generic = { version, sha256 }:
-  stdenv.mkDerivation rec {
+let generic = { version, hash }:
+  stdenvNoCC.mkDerivation rec {
     pname = "alloy${lib.versions.major version}";
     inherit version;
 
     src = fetchurl {
-      inherit sha256;
+      inherit hash;
       url = "https://github.com/AlloyTools/org.alloytools.alloy/releases/download/v${version}/org.alloytools.alloy.dist.jar";
     };
 
-    desktopItem = makeDesktopItem rec {
-      name = pname;
-      exec = name;
-      icon = name;
-      desktopName = "Alloy ${lib.versions.major version}";
-      genericName = "Relational modelling tool";
-      comment = meta.description;
-      categories = [ "Development" "IDE" "Education" ];
-    };
+    desktopItems = [
+      (makeDesktopItem {
+        name = pname;
+        exec = pname;
+        icon = pname;
+        desktopName = "Alloy ${lib.versions.major version}";
+        genericName = "Relational modelling tool";
+        comment = meta.description;
+        categories = [ "Development" "IDE" "Education" ];
+      })
+    ];
+
+    nativeBuildInputs = [ copyDesktopItems makeWrapper ];
 
-    nativeBuildInputs = [ makeWrapper ];
+    dontUnpack = true;
+    dontConfigure = true;
+    dontBuild = true;
+
+    installPhase = ''
+      runHook preInstall
 
-    buildCommand = ''
       jar=$out/share/alloy/${pname}.jar
       install -Dm644 ${src} $jar
 
-      mkdir -p $out/bin
       makeWrapper ${jre}/bin/java $out/bin/${pname} --add-flags \
         "-jar $jar"
 
       install -Dm644 ${./icon.png} $out/share/pixmaps/${pname}.png
-      cp -r ${desktopItem}/share/applications $out/share
+
+      runHook postInstall
     '';
 
-    meta = with lib; {
+    meta = {
       description = "Language & tool for relational models";
       longDescription = ''
         Alloy is a language for describing structures and a tool for exploring
@@ -45,24 +53,25 @@ let generic = { version, sha256 }:
         finds structures that satisfy them. Structures are displayed graphically,
         and their appearance can be customized for the domain at hand.
       '';
-      homepage = "http://alloytools.org/";
-      downloadPage = "http://alloytools.org/download.html";
-      sourceProvenance = with sourceTypes; [ binaryBytecode ];
-      license = licenses.mit;
-      platforms = platforms.unix;
-      maintainers = with maintainers; [ notbandali ];
+      homepage = "https://alloytools.org/";
+      downloadPage = "https://alloytools.org/download.html";
+      sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
+      license = lib.licenses.mit;
+      platforms = lib.platforms.unix;
+      maintainers = with lib.maintainers; [ notbandali ];
+      mainProgram = pname;
     };
   };
 
 in rec {
-  alloy5 = generic rec {
+  alloy5 = generic {
     version = "5.1.0";
-    sha256 = "02k9khs4k5nc86x9pp5k3vcb0kiwdgcin46mlap4fycnr673xd53";
+    hash = "sha256-o7Q+jsmWeUeuotUQG9lrPE6w2B6z3Ju6QcyWSTScaQo=";
   };
 
-  alloy6 = generic rec {
+  alloy6 = generic {
     version = "6.0.0";
-    sha256 = "sha256-rA7mNxcu0DWkykMyfV4JwFmQqg0HOIcwjjD4jCRxNww=";
+    hash = "sha256-rA7mNxcu0DWkykMyfV4JwFmQqg0HOIcwjjD4jCRxNww=";
   };
 
   alloy = alloy5;

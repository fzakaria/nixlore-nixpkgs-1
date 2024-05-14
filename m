From: "John Napoli" <jnapoli@itsporkroll.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Implement recommended changes to pkgs/by-name/du/duplicacy-web/package.nix
Date: Tue, 14 May 2024 00:39:57 +0000
Message-ID: <311512.patch.83a5a74acdc8@nixpkgs.nixlore.dev>
In-Reply-To: <311512@nixpkgs.nixlore.dev>
References: <311512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311512/commits/83a5a74acdc820627dbbc864c1787d0d87b0a6f2
X-GitHub-Login: DogeRam1500
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/du/duplicacy-web/package.nix | 47 +++++++++++++----------
 1 file changed, 26 insertions(+), 21 deletions(-)

diff --git a/pkgs/by-name/du/duplicacy-web/package.nix b/pkgs/by-name/du/duplicacy-web/package.nix
index 22c80970646c..29bd7f820a1b 100644
--- a/pkgs/by-name/du/duplicacy-web/package.nix
+++ b/pkgs/by-name/du/duplicacy-web/package.nix
@@ -1,29 +1,31 @@
 { stdenv, fetchurl, lib }:
 
 let
+  inherit (stdenv.hostPlatform) system;
+
   version = "1.8.1";
-  urls = {
-    x86_64-linux = "https://acrosync.com/duplicacy-web/duplicacy_web_linux_x64_${version}";
-    aarch64-linux = "https://acrosync.com/duplicacy-web/duplicacy_web_linux_arm64_${version}";
-    armv5tel-linux = "https://acrosync.com/duplicacy-web/duplicacy_web_linux_arm_${version}";
-  };
-  hashes = {
-    "x86_64-linux" = "sha256-XgyMlA7rN4YU6bXWP52/9K2LhEigjzgD2xQenGU6dn4=";
-    "aarch64-linux" = "sha256-M2RluQKsP1002khAXwWcrTMeBu8sHgV8d9iYRMw3Zbc=";
-    "armv5tel-linux" = "sha256-O4CHtKiRTciqKehwCNOJciD8wP40cL95n+Qg/NhVSGQ=";
+  platforms = {
+    x86_64-linux = {
+      url = "https://acrosync.com/duplicacy-web/duplicacy_web_linux_x64_${version}";
+      hash = "sha256-XgyMlA7rN4YU6bXWP52/9K2LhEigjzgD2xQenGU6dn4=";
+    };
+    aarch64-linux = {
+      url = "https://acrosync.com/duplicacy-web/duplicacy_web_linux_arm64_${version}";
+      hash = "sha256-M2RluQKsP1002khAXwWcrTMeBu8sHgV8d9iYRMw3Zbc=";
+    };
+    armv5tel-linux = {
+      url = "https://acrosync.com/duplicacy-web/duplicacy_web_linux_arm_${version}";
+      hash = "sha256-O4CHtKiRTciqKehwCNOJciD8wP40cL95n+Qg/NhVSGQ=";
+    };
   };
 in
-
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "duplicacy-web";
-  version = version;
+  inherit version;
 
-  src = fetchurl {
-    url = urls.${stdenv.hostPlatform.system};
-    sha256 = hashes.${stdenv.hostPlatform.system};
-  };
-
-  phases = [ "installPhase" ];
+  src = fetchurl (platforms.${system} or throw "Unsupported system: ${system}");
+  dontUnpack = true;
+  dontBuild = true;
 
   installPhase = ''
     mkdir -p $out/bin
@@ -31,12 +33,15 @@ stdenv.mkDerivation {
     chmod +x $out/bin/duplicacy-web
   '';
 
-  meta = with lib; {
+  meta =  {
     homepage = "https://duplicacy.com";
     description = "A new generation cloud backup tool with web-based GUI";
-    platforms = platforms.linux;
+    platforms = lib.attrNames platforms;
     license = licenses.unfree;
-    maintainers = [ maintainers.DogeRam1500 ];
+    maintainers = with lib.maintainers; [ DogeRam1500 ];
     downloadPage = "https://duplicacy.com/download.html";
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
   };
 }
+
+

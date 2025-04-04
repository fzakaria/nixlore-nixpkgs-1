From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xmlbeans: 5.1.1-20220819 -> 5.3.0-20241203
Date: Fri, 04 Apr 2025 19:58:10 +0000
Message-ID: <396114.patch.fcff42251885@nixpkgs.nixlore.dev>
In-Reply-To: <396114@nixpkgs.nixlore.dev>
References: <396114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396114/commits/fcff42251885bf641ae758a54c9ff485359f55c5
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xm/xmlbeans/package.nix | 29 ++++++++++++++++------------
 1 file changed, 17 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/xm/xmlbeans/package.nix b/pkgs/by-name/xm/xmlbeans/package.nix
index d761ac697d7b..cf465b645eea 100644
--- a/pkgs/by-name/xm/xmlbeans/package.nix
+++ b/pkgs/by-name/xm/xmlbeans/package.nix
@@ -5,41 +5,46 @@
   jre_headless,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "xmlbeans";
-  version = "5.1.1-20220819";
+  version = "5.3.0-20241203";
 
   src = fetchzip {
     # old releases are deleted from the cdn
-    url = "https://web.archive.org/web/20230313151507/https://dlcdn.apache.org/poi/xmlbeans/release/bin/xmlbeans-bin-${version}.zip";
-    sha256 = "sha256-TDnWo1uJWL6k6Z8/uaF2LBNzRVQMHYopYze/2Fb/0aI=";
+    url = "https://web.archive.org/web/20250404194918/https://dlcdn.apache.org/poi/xmlbeans/release/bin/apache-xmlbeans-bin-5.3.0-20241203.zip";
+    hash = "sha256-AeV+s0VfBgb0YbsY6dNJeqcsguZhDmjuyqXT/415a3k=";
+    stripRoot = false;
   };
 
   postPatch = ''
+    cp -r apache-xmlbeans-*/* .
+    rm -r apache-xmlbeans-*
     rm bin/*.cmd
     substituteInPlace bin/dumpxsb \
-      --replace 'echo `dirname $0`' ""
-
+      --replace-fail 'echo `dirname $0`' ""
     substituteInPlace bin/_setlib \
-      --replace 'echo XMLBEANS_LIB=$XMLBEANS_LIB' ""
-
+      --replace-fail 'echo XMLBEANS_LIB=$XMLBEANS_LIB' ""
     for file in bin/*; do
       substituteInPlace $file \
-        --replace "java " "${jre_headless}/bin/java "
+        --replace-warn "java " "${jre_headless}/bin/java "
     done
   '';
 
   installPhase = ''
+    runHook preInstall
+
     mkdir -p $out
     chmod +x bin/*
     cp -r bin/ lib/ $out/
+
+    runHook postInstall
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Java library for accessing XML by binding it to Java types";
     homepage = "https://xmlbeans.apache.org/";
     downloadPage = "https://dlcdn.apache.org/poi/xmlbeans/release/bin/";
-    license = licenses.asl20;
+    license = lib.licenses.asl20;
     maintainers = [ ];
   };
-}
+})

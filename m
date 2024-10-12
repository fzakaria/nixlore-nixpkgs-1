From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fop: 2.8 -> 2.10
Date: Sat, 12 Oct 2024 16:55:12 +0000
Message-ID: <348116.patch.031bb6a8eb42@nixpkgs.nixlore.dev>
In-Reply-To: <348116@nixpkgs.nixlore.dev>
References: <348116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348116/commits/031bb6a8eb42904060c49ecd985a2af97e510ba3
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/fop/package.nix | 74 +++++++++++++--------------------
 1 file changed, 30 insertions(+), 44 deletions(-)

diff --git a/pkgs/by-name/fo/fop/package.nix b/pkgs/by-name/fo/fop/package.nix
index 4981ec2a7a0c..10f09ee5514f 100644
--- a/pkgs/by-name/fo/fop/package.nix
+++ b/pkgs/by-name/fo/fop/package.nix
@@ -1,60 +1,43 @@
-{ lib
-, stdenv
-, fetchurl
-, fetchpatch
-, ant
-, jdk
-, jre
-, makeWrapper
-, stripJavaArchivesHook
+{
+  lib,
+  fetchFromGitHub,
+  maven,
+  jre,
+  makeWrapper,
+  stripJavaArchivesHook,
 }:
 
-stdenv.mkDerivation (finalAttrs: {
+maven.buildMavenPackage rec {
   pname = "fop";
-  version = "2.8";
+  version = "2.10";
 
-  src = fetchurl {
-    url = "mirror://apache/xmlgraphics/fop/fop-${finalAttrs.version}-src.tar.gz";
-    hash = "sha256-b7Av17wu6Ar/npKOiwYqzlvBFSIuXTpqTacM1sxtBvc=";
+  src = fetchFromGitHub {
+    owner = "apache";
+    repo = "xmlgraphics-fop";
+    rev = "refs/tags/${lib.replaceStrings [ "." ] [ "_" ] version}";
+    hash = "sha256-vp2+RTARdTRuuXBlB956tn7qsKc6baG4qEYe3c4XtFk=";
   };
 
-  patches = [
-    (fetchpatch {
-      name = "CVE-2024-28168.patch";
-      url = "https://github.com/apache/xmlgraphics-fop/commit/d96ba9a11710d02716b6f4f6107ebfa9ccec7134.patch";
-      hash = "sha256-zmUA1Tq6iZtvNECCiXebXodp6AikBn10NTZnVHpPMlw=";
-    })
-  ];
+  # Note: the hash changes if we disable/enable testing
+  mvnHash = "sha256-J4SgJfd6gdMMJetrzDhXgIhVgpsZJ+kXDdA97PAoW/A=";
+
+  mvnParameters = "-DskipTests";
 
   nativeBuildInputs = [
-    ant
-    jdk
     makeWrapper
-    stripJavaArchivesHook
+    # stripJavaArchivesHook
   ];
 
-  # Note: not sure if this is needed anymore
-  env.JAVA_TOOL_OPTIONS = "-Dfile.encoding=UTF8";
-
-  buildPhase = ''
-    runHook preBuild
-
-    # build only the "package" target, which generates the fop command.
-    ant -f fop/build.xml package
-
-    runHook postBuild
-  '';
-
   installPhase = ''
     runHook preInstall
 
-    mkdir -p $out/lib $out/share/doc/fop
-    cp fop/build/*.jar fop/lib/*.jar $out/lib/
-    cp -r README fop/examples/ $out/share/doc/fop/
+    install -Dm644 fop*/target/*.jar -t "$out/lib"
+    install -Dm644 README -t "$out/share/doc/fop"
+    cp -r fop/examples/ "$out/share/doc/fop"
 
-    # There is a fop script in the source archive, but it has many impurities.
-    # Instead of patching out 90 % of the script, we write our own.
-    makeWrapper ${jre}/bin/java $out/bin/fop \
+    # fop-transcoder-allinone bundles dependencies that will be used by fop-core
+    # we might need to figure out a way to not have to abuse this
+    makeWrapper ${lib.getExe jre} "$out/bin/fop" \
         --add-flags "-Djava.awt.headless=true" \
         --add-flags "-classpath $out/lib/\*" \
         --add-flags "org.apache.fop.cli.Main"
@@ -80,11 +63,14 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://xmlgraphics.apache.org/fop/";
     license = lib.licenses.asl20;
     mainProgram = "fop";
-    maintainers = with lib.maintainers; [ bjornfor tomasajt ];
+    maintainers = with lib.maintainers; [
+      bjornfor
+      tomasajt
+    ];
     platforms = jre.meta.platforms;
     sourceProvenance = with lib.sourceTypes; [
       fromSource
       binaryBytecode # source bundles dependencies as jars
     ];
   };
-})
+}

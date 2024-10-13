From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] swt: 4.5 -> 4.33 & more
Date: Sun, 13 Oct 2024 19:39:24 +0000
Message-ID: <347022.c2409099579@nixpkgs.nixlore.dev>
In-Reply-To: <347022@nixpkgs.nixlore.dev>
References: <347022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347022#issuecomment-2409099579
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMO it is clearly wrong that those `.css` and `.properties` files are missing from the SWT JAR, regardless of any other issues.

Also, for reference, these are the changes I made to get DataExplorer working:
```diff
diff --git a/pkgs/by-name/da/dataexplorer/package.nix b/pkgs/by-name/da/dataexplorer/package.nix
index 4ee2b0a0e81a..09406b6b3beb 100644
--- a/pkgs/by-name/da/dataexplorer/package.nix
+++ b/pkgs/by-name/da/dataexplorer/package.nix
@@ -4,11 +4,12 @@
 , ant
 # executable fails to start for jdk > 17
 , jdk17
+, swt
 , makeWrapper
 , strip-nondeterminism
-}:
-
-stdenv.mkDerivation (finalAttrs: {
+}: let
+  swt-jdk17 = swt.override { jdk = jdk17; };
+in stdenv.mkDerivation (finalAttrs: {
   pname = "dataexplorer";
   version = "3.9.0";
 
@@ -40,12 +41,15 @@ stdenv.mkDerivation (finalAttrs: {
     runHook preInstall
 
     ant -Dprefix=$out/share/ -f build/build.xml install
+    # Use SWT from nixpkgs
+    ln -sf '${swt-jdk17}/jars/swt.jar' "$out/share/DataExplorer/java/ext/swt.jar"
 
     # The sources contain a wrapper script in $out/share/DataExplorer/DataExplorer
     # but it hardcodes bash shebang and does not pin the java path.
     # So we create our own wrapper, using similar cmdline args as upstream.
     mkdir -p $out/bin
     makeWrapper ${jdk17}/bin/java $out/bin/DataExplorer \
+      --prefix LD_LIBRARY_PATH : '${swt-jdk17}/lib' \
       --add-flags "-Xms64m -Xmx3092m -jar $out/share/DataExplorer/DataExplorer.jar" \
       --set SWT_GTK3 0
 
diff --git a/pkgs/by-name/sw/swt/package.nix b/pkgs/by-name/sw/swt/package.nix
index 04d880dc3368..b06eaa9ab08c 100644
--- a/pkgs/by-name/sw/swt/package.nix
+++ b/pkgs/by-name/sw/swt/package.nix
@@ -75,7 +75,9 @@ stdenv.mkDerivation (finalAttrs: {
   postBuild = ''
     cd ../
     mkdir out
-    find org/ -name '*.java' -type f -exec javac -d out/ {} +
+    find org/ -name '*.java' -type f -exec javac -encoding utf8 -d out/ {} +
+    # Copy non Java resource files
+    find org/ -not -name '*.java' -not -name '*.html' -type f -exec cp {} out/{} \;
   '';
 
   # The makefile doesn't have an install target, the installation of the shared

```

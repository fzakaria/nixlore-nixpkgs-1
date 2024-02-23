From: "pcasaretto" <pcasaretto@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] wip
Date: Fri, 23 Feb 2024 08:34:44 +0000
Message-ID: <290808.patch.2bd2c392c1b1@nixpkgs.nixlore.dev>
In-Reply-To: <290808@nixpkgs.nixlore.dev>
References: <290808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290808/commits/2bd2c392c1b1214c39631ae8124d8743eac7b5e0
X-GitHub-Login: rollf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/corretto/11.nix    |  3 +-
 .../compilers/corretto/mk-corretto.nix        | 28 ++++++++++++++++---
 2 files changed, 26 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/compilers/corretto/11.nix b/pkgs/development/compilers/corretto/11.nix
index f7b897224ca8..de93ac2fb89f 100644
--- a/pkgs/development/compilers/corretto/11.nix
+++ b/pkgs/development/compilers/corretto/11.nix
@@ -12,11 +12,12 @@
 , zip
 , darwin
 , cups
+, iconv
 }:
 
 let
   corretto = import ./mk-corretto.nix {
-    inherit lib stdenv autoconf rsync runCommand testers which xcbuild zip darwin cups;
+    inherit lib stdenv autoconf rsync runCommand testers which xcbuild zip darwin cups iconv;
     jdk = jdk11;
     gradle = gradle_7;
     version = "11.0.20.9.1";
diff --git a/pkgs/development/compilers/corretto/mk-corretto.nix b/pkgs/development/compilers/corretto/mk-corretto.nix
index 748ed135f8c0..802d295470b9 100644
--- a/pkgs/development/compilers/corretto/mk-corretto.nix
+++ b/pkgs/development/compilers/corretto/mk-corretto.nix
@@ -13,6 +13,7 @@
 , zip
 , darwin
 , cups
+, iconv
 }:
 
 # Each Corretto version is based on a corresponding OpenJDK version. So
@@ -28,6 +29,14 @@ let
   # See https://github.com/corretto/corretto-17/blob/release-17.0.8.8.1/build.gradle#L40
   # "major.minor.security.build.revision"
   #
+  xnu = darwin.xnu.overrideAttrs (finalAttrs: oldAttrs: {
+    postInstall = oldAttrs.postInstall + ''
+      # The `xnu` derivation is used as `--with-sysroot` in the build phase.
+      # correto assumes certain paths to be present in the sysroot.
+      # https://github.com/corretto/corretto-11/blob/22d3ba74941d48a775ef44c69e1a8e92d099cb8e/make/gensrc/Gensrc-jdk.hotspot.agent.gmk#L51
+      ln -s $out $out/usr
+    '';
+  });
 in
 jdk.overrideAttrs (finalAttrs: oldAttrs: {
   inherit pname version src;
@@ -35,7 +44,11 @@ jdk.overrideAttrs (finalAttrs: oldAttrs: {
 
   # env.NIX_DEBUG = "7";
   #
-  env.NIX_CFLAGS_COMPILE = "-Wno-implicit-int-float-conversion";
+  env.NIX_CFLAGS_COMPILE = builtins.concatStringsSep " " [
+    "-Wno-implicit-int-float-conversion"
+    "-Wno-deprecated-non-prototype"
+    "-Wno-deprecated-builtins"
+  ];
 
   nativeBuildInputs = oldAttrs.nativeBuildInputs
                       ++ [ jdk gradle rsync ]
@@ -49,8 +62,11 @@ jdk.overrideAttrs (finalAttrs: oldAttrs: {
                         cups
                         darwin.libobjc
                         darwin.apple_sdk.frameworks.Foundation
+                        darwin.apple_sdk.frameworks.Cocoa
+                        darwin.apple_sdk.frameworks.Kerberos
+                        iconv
+                        xnu
                       ];
-   
 
   postPatch = ''
     # The rpm/deb task definitions require a Gradle plugin which we don't
@@ -62,6 +78,11 @@ jdk.overrideAttrs (finalAttrs: oldAttrs: {
     for file in $(find installers -name "build.gradle"); do
       substituteInPlace $file --replace "workingDir '/usr/bin'" "workingDir '.'"
     done
+
+    # Remove the "sanity check" present in make/autoconf/basic.m4
+    for file in $(find make/autoconf -name "basic.m4"); do
+      substituteInPlace $file --replace "if test ! -f \"\$SYSROOT/System/Library/Frameworks/Foundation.framework/Headers/Foundation.h\"; then" "if false; then"
+    done
   '';
 
   buildPhase =
@@ -73,9 +94,8 @@ jdk.overrideAttrs (finalAttrs: oldAttrs: {
           ":installers:mac:tar:packaging"
         else ":installers:linux:universal:tar:packageBuildResults";
       extraConfig = builtins.concatStringsSep " " [
-        "--with-sysroot=${darwin.apple_sdk.frameworks.Foundation}"
         # Fix "configure: error: Invalid SDK or SYSROOT path, dependent framework headers not found"
-        "--with-xcode-path=${xcbuild}/Applications/Xcode.app"
+        "--with-sysroot=${xnu}"
         # Fix error: 'new' file not found
         "--disable-precompiled-headers"
         # Fix missing cups

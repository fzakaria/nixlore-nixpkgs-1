From: "pcasaretto" <pcasaretto@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] add more missing deps
Date: Fri, 23 Feb 2024 08:34:46 +0000
Message-ID: <290808.patch.5cb48378d622@nixpkgs.nixlore.dev>
In-Reply-To: <290808@nixpkgs.nixlore.dev>
References: <290808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290808/commits/5cb48378d62289f8074d0b1311ae8cca4a4e145f
X-GitHub-Login: rollf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/corretto/11.nix    |  4 +++-
 .../compilers/corretto/mk-corretto.nix        | 23 +++++++++++++++----
 2 files changed, 22 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/compilers/corretto/11.nix b/pkgs/development/compilers/corretto/11.nix
index de93ac2fb89f..71012c209141 100644
--- a/pkgs/development/compilers/corretto/11.nix
+++ b/pkgs/development/compilers/corretto/11.nix
@@ -13,11 +13,13 @@
 , darwin
 , cups
 , iconv
+, libnet
+, libzip
 }:
 
 let
   corretto = import ./mk-corretto.nix {
-    inherit lib stdenv autoconf rsync runCommand testers which xcbuild zip darwin cups iconv;
+    inherit lib stdenv autoconf rsync runCommand testers which xcbuild zip darwin cups iconv libnet libzip;
     jdk = jdk11;
     gradle = gradle_7;
     version = "11.0.20.9.1";
diff --git a/pkgs/development/compilers/corretto/mk-corretto.nix b/pkgs/development/compilers/corretto/mk-corretto.nix
index 7d9adebb656a..1d1eb86553fd 100644
--- a/pkgs/development/compilers/corretto/mk-corretto.nix
+++ b/pkgs/development/compilers/corretto/mk-corretto.nix
@@ -14,6 +14,8 @@
 , darwin
 , cups
 , iconv
+, libnet
+, libzip
 }:
 
 # Each Corretto version is based on a corresponding OpenJDK version. So
@@ -61,11 +63,24 @@ jdk.overrideAttrs (finalAttrs: oldAttrs: {
                         darwin.stubs.setfile
                         cups
                         darwin.libobjc
-                        darwin.apple_sdk.frameworks.Foundation
+                        libnet
+                        libzip
+
+                        darwin.apple_sdk.frameworks.Accelerate
+                        darwin.apple_sdk.frameworks.ApplicationServices
+                        darwin.apple_sdk.frameworks.AudioToolbox
+                        darwin.apple_sdk.frameworks.Carbon
                         darwin.apple_sdk.frameworks.Cocoa
-                        darwin.apple_sdk.frameworks.Kerberos
+                        darwin.apple_sdk.frameworks.CoreFoundation
+                        darwin.apple_sdk.frameworks.CoreServices
+                        darwin.apple_sdk.frameworks.ExceptionHandling
+                        darwin.apple_sdk.frameworks.Foundation
                         darwin.apple_sdk.frameworks.JavaRuntimeSupport
                         darwin.apple_sdk.frameworks.JavaVM
+                        darwin.apple_sdk.frameworks.Kerberos
+                        darwin.apple_sdk.frameworks.Security
+                        darwin.apple_sdk.frameworks.SystemConfiguration
+
                         iconv
                         xnu
                       ];
@@ -78,12 +93,12 @@ jdk.overrideAttrs (finalAttrs: oldAttrs: {
 
     # `/usr/bin/rsync` is invoked to copy the source tree. We don't have that.
     for file in $(find installers -name "build.gradle"); do
-      substituteInPlace $file --replace "workingDir '/usr/bin'" "workingDir '.'"
+      substituteInPlace $file --replace-fail "workingDir '/usr/bin'" "workingDir '.'"
     done
 
     # Remove the "sanity check" present in make/autoconf/basic.m4
     for file in $(find make/autoconf -name "basic.m4"); do
-      substituteInPlace $file --replace "if test ! -f \"\$SYSROOT/System/Library/Frameworks/Foundation.framework/Headers/Foundation.h\"; then" "if false; then"
+      substituteInPlace $file --replace-fail "if test ! -f \"\$SYSROOT/System/Library/Frameworks/Foundation.framework/Headers/Foundation.h\"; then" "if false; then"
     done
   '';
 

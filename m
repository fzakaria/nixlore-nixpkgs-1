From: "Jake Waksbaum" <jake.waksbaum@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opensmalltalk-vm: 202206021410 -> 202312181441
Date: Mon, 05 Feb 2024 05:11:15 +0000
Message-ID: <286421.patch.a9f81bf2ab0c@nixpkgs.nixlore.dev>
In-Reply-To: <286421@nixpkgs.nixlore.dev>
References: <286421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286421/commits/a9f81bf2ab0c00c93eea4cd3d0ff33334f048338
X-GitHub-Login: jbaum98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/opensmalltalk-vm/default.nix    | 12 ++++++---
 .../opensmalltalk-vm/printOptionStrings.patch | 26 +++++++++++++++++++
 2 files changed, 35 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/development/compilers/opensmalltalk-vm/printOptionStrings.patch

diff --git a/pkgs/development/compilers/opensmalltalk-vm/default.nix b/pkgs/development/compilers/opensmalltalk-vm/default.nix
index a049e3e8abec..5e23b46359d6 100644
--- a/pkgs/development/compilers/opensmalltalk-vm/default.nix
+++ b/pkgs/development/compilers/opensmalltalk-vm/default.nix
@@ -14,6 +14,7 @@
 , pango
 , pkg-config
 , xorg
+, libGL
 }:
 let
   buildVM =
@@ -29,8 +30,8 @@ let
       src = fetchFromGitHub {
         owner = "OpenSmalltalk";
         repo = "opensmalltalk-vm";
-        rev = "202206021410";
-        hash = "sha256-QqElPiJuqD5svFjWrLz1zL0Tf+pHxQ2fPvkVRn2lyBI=";
+        rev = "202312181441";
+        hash = "sha256-j8fVL8072ccdaRyW5sPDcYXxMcIZIvSFJ+4Q1+41ey0=";
       };
     in
     stdenv.mkDerivation {
@@ -41,6 +42,10 @@ let
 
       inherit src;
 
+      # Fixes build errors triggered by the format-security compiler flag
+      # and caused by passing non-literals as the first argument to printf.
+      patches = [ ./printOptionStrings.patch ];
+
       postPatch =
         ''
           vmVersionFiles=$(sed -n 's/^versionfiles="\(.*\)"/\1/p' ./scripts/updateSCCSVersions)
@@ -71,7 +76,7 @@ let
 
       configureFlags = [ "--with-scriptname=${scriptName}" ] ++ configureFlags;
 
-      buildFlags = [ "all" ];
+      buildFlags = [ "getversion" "all" ];
 
       enableParallelBuilding = true;
 
@@ -83,6 +88,7 @@ let
       buildInputs = [
         alsa-lib
         freetype
+        libGL
         libpulseaudio
         libtool
         libuuid
diff --git a/pkgs/development/compilers/opensmalltalk-vm/printOptionStrings.patch b/pkgs/development/compilers/opensmalltalk-vm/printOptionStrings.patch
new file mode 100644
index 000000000000..3a8f7e992c55
--- /dev/null
+++ b/pkgs/development/compilers/opensmalltalk-vm/printOptionStrings.patch
@@ -0,0 +1,26 @@
+diff --git a/platforms/iOS/vm/OSX/sqSqueakOSXApplication.m b/platforms/iOS/vm/OSX/sqSqueakOSXApplication.m
+index d248e9fd0..0ae695061 100644
+--- a/platforms/iOS/vm/OSX/sqSqueakOSXApplication.m
++++ b/platforms/iOS/vm/OSX/sqSqueakOSXApplication.m
+@@ -559,7 +559,7 @@ printOptionStrings()
+ 			sizeof(char *),
+ 			(int (*)(const void*,const void*))sortStrings);
+ 	while (--count >= 0)
+-		printf(optionStrings[count]);
++		printf("%s", optionStrings[count]);
+ }
+ 
+ - (void) printUsage {
+diff --git a/platforms/unix/vm/sqUnixMain.c b/platforms/unix/vm/sqUnixMain.c
+index 4795563f5..419f527e3 100644
+--- a/platforms/unix/vm/sqUnixMain.c
++++ b/platforms/unix/vm/sqUnixMain.c
+@@ -1829,7 +1829,7 @@ printOptionStrings()
+ 			sizeof(char *),
+ 			(int (*)(const void*,const void*))sortStrings);
+ 	while (--count >= 0)
+-		printf(optionStrings[count]);
++		printf("%s", optionStrings[count]);
+ }
+ 
+ void

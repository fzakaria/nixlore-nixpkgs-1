From: "Xandor Schiefer" <me@xandor.co.za>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] firefox*: fix collisions due to identical `binaryName`
Date: Mon, 11 Mar 2024 12:48:28 +0000
Message-ID: <294971.patch.57c6062191ff@nixpkgs.nixlore.dev>
In-Reply-To: <294971@nixpkgs.nixlore.dev>
References: <294971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294971/commits/57c6062191ffe792849724f2d8a36c2d0036e388
X-GitHub-Login: zeorin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All `nixpkgs` Firefox builds are built with the same `binaryName`, and
as a result these packages collide when installing the unwrapped
packages, or even in the case of the wrapped packages, although the
`nameSuffix` is set differently for `firefox-beta`,
`firefox-devedition`, and `firefox-esr-115`, inside of the wrapper a
`".${binaryName}-old"` file is created, and _these_ still collide with
one another.

In NixOS, this is not an issue because the call to `buildEnv` allows
collisions, but in the case of Home Manager, its call to `buildEnv` does
not, and so one cannot install multiple versions of these packages at
the same time.

The `-bin` variants already have different binary names, as Mozilla
builds them with different binary names. I have adjusted the `nixpkgs`
builds of Firefox to use different binary names.
---
 pkgs/applications/networking/browsers/firefox/common.nix | 1 +
 .../networking/browsers/firefox/packages.nix             | 9 ++++++---
 pkgs/applications/networking/browsers/floorp/default.nix | 1 -
 .../networking/browsers/librewolf/librewolf.nix          | 1 -
 pkgs/top-level/all-packages.nix                          | 3 ---
 5 files changed, 7 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
index 81ab6cd1fa17..820d234afb9c 100644
--- a/pkgs/applications/networking/browsers/firefox/common.nix
+++ b/pkgs/applications/networking/browsers/firefox/common.nix
@@ -399,6 +399,7 @@ buildStdenv.mkDerivation {
     "--enable-application=${application}"
     "--enable-default-toolkit=cairo-gtk3${lib.optionalString waylandSupport "-wayland"}"
     "--enable-system-pixman"
+    "--with-app-name=${binaryName}"
     "--with-distribution-id=org.nixos"
     "--with-libclang-path=${llvmPackagesBuildBuild.libclang.lib}/lib"
     "--with-system-ffi"
diff --git a/pkgs/applications/networking/browsers/firefox/packages.nix b/pkgs/applications/networking/browsers/firefox/packages.nix
index 2cd6a8977f8e..8ba3f7103e33 100644
--- a/pkgs/applications/networking/browsers/firefox/packages.nix
+++ b/pkgs/applications/networking/browsers/firefox/packages.nix
@@ -33,6 +33,7 @@
 
   firefox-beta = buildMozillaMach rec {
     pname = "firefox-beta";
+    binaryName = "firefox-beta";
     version = "128.0b3";
     applicationName = "Mozilla Firefox Beta";
     src = fetchurl {
@@ -51,7 +52,7 @@
                                              # not in `badPlatforms` because cross-compilation on 64-bit machine might work.
       maxSilent = 14400; # 4h, double the default of 7200s (c.f. #129212, #129115)
       license = lib.licenses.mpl20;
-      mainProgram = "firefox";
+      mainProgram = binaryName;
     };
     tests = [ nixosTests.firefox-beta ];
     updateScript = callPackage ./update.nix {
@@ -62,6 +63,7 @@
 
   firefox-devedition = buildMozillaMach rec {
     pname = "firefox-devedition";
+    binaryName = "firefox-developer-edition";
     version = "128.0b3";
     applicationName = "Mozilla Firefox Developer Edition";
     requireSigning = false;
@@ -82,7 +84,7 @@
                                              # not in `badPlatforms` because cross-compilation on 64-bit machine might work.
       maxSilent = 14400; # 4h, double the default of 7200s (c.f. #129212, #129115)
       license = lib.licenses.mpl20;
-      mainProgram = "firefox";
+      mainProgram = binaryName;
     };
     tests = [ nixosTests.firefox-devedition ];
     updateScript = callPackage ./update.nix {
@@ -94,6 +96,7 @@
 
   firefox-esr-115 = buildMozillaMach rec {
     pname = "firefox-esr-115";
+    binaryName = "firefox-esr";
     version = "115.12.0esr";
     applicationName = "Mozilla Firefox ESR";
     src = fetchurl {
@@ -111,7 +114,7 @@
       broken = stdenv.buildPlatform.is32bit; # since Firefox 60, build on 32-bit platforms fails with "out of memory".
                                              # not in `badPlatforms` because cross-compilation on 64-bit machine might work.
       license = lib.licenses.mpl20;
-      mainProgram = "firefox";
+      mainProgram = binaryName;
     };
     tests = [ nixosTests.firefox-esr-115 ];
     updateScript = callPackage ./update.nix {
diff --git a/pkgs/applications/networking/browsers/floorp/default.nix b/pkgs/applications/networking/browsers/floorp/default.nix
index 9541153d8cc1..ecd059f645c8 100644
--- a/pkgs/applications/networking/browsers/floorp/default.nix
+++ b/pkgs/applications/networking/browsers/floorp/default.nix
@@ -26,7 +26,6 @@
   };
 
   extraConfigureFlags = [
-    "--with-app-name=${pname}"
     "--with-app-basename=${applicationName}"
     "--with-unsigned-addon-scopes=app,system"
   ];
diff --git a/pkgs/applications/networking/browsers/librewolf/librewolf.nix b/pkgs/applications/networking/browsers/librewolf/librewolf.nix
index bb35d92a3d62..8516958e906c 100644
--- a/pkgs/applications/networking/browsers/librewolf/librewolf.nix
+++ b/pkgs/applications/networking/browsers/librewolf/librewolf.nix
@@ -9,7 +9,6 @@ rec {
   extraPatches = [ ];
 
   extraConfigureFlags = [
-    "--with-app-name=librewolf"
     "--with-app-basename=LibreWolf"
     "--with-unsigned-addon-scopes=app,system"
   ];
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e846c3409166..083bd3b50c30 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -30965,13 +30965,11 @@ with pkgs;
 
   firefox = wrapFirefox firefox-unwrapped { };
   firefox-beta = wrapFirefox firefox-beta-unwrapped {
-    nameSuffix = "-beta";
     desktopName = "Firefox Beta";
     wmClass = "firefox-beta";
     icon = "firefox-beta";
   };
   firefox-devedition = wrapFirefox firefox-devedition-unwrapped {
-    nameSuffix = "-devedition";
     desktopName = "Firefox Developer Edition";
     wmClass = "firefox-devedition";
     icon = "firefox-devedition";
@@ -30981,7 +30979,6 @@ with pkgs;
 
   firefox-esr = firefox-esr-115;
   firefox-esr-115 = wrapFirefox firefox-esr-115-unwrapped {
-    nameSuffix = "-esr";
     desktopName = "Firefox ESR";
     wmClass = "firefox-esr";
     icon = "firefox-esr";

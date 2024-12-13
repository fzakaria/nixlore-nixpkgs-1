From: "NewDawn0" <newdawn.v0.0+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/20] Applay meta changes
Date: Fri, 13 Dec 2024 17:37:44 +0000
Message-ID: <364975.patch.219e00a8cf14@nixpkgs.nixlore.dev>
In-Reply-To: <364975@nixpkgs.nixlore.dev>
References: <364975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364975/commits/219e00a8cf148815742c42e3a7b28a5cb8c879c0
X-GitHub-Login: NewDawn0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Remove `with lib;` in meta
- Improve descriptions
- Add long descriptions
---
 pkgs/by-name/an/ansi-cheatsheet/package.nix | 14 +++++++++-----
 pkgs/by-name/as/ascii-weather/package.nix   | 14 +++++++++-----
 pkgs/by-name/cd/cd-up/package.nix           | 12 ++++++++----
 pkgs/by-name/cl/cli-notify/package.nix      | 14 ++++++++------
 pkgs/by-name/di/dirstack/package.nix        | 11 +++++++++--
 pkgs/by-name/ex/extract/package.nix         | 13 +++++++++----
 pkgs/by-name/ge/gen/package.nix             | 15 +++++++++------
 pkgs/by-name/ni/nixie-clock/package.nix     | 13 +++++++++----
 pkgs/by-name/no/note/package.nix            | 15 +++++++++------
 pkgs/by-name/sh/shredder/package.nix        | 13 +++++++++----
 pkgs/by-name/tr/translate/package.nix       | 14 +++++++++-----
 pkgs/by-name/vo/vocab/package.nix           | 14 +++++++++-----
 12 files changed, 106 insertions(+), 56 deletions(-)

diff --git a/pkgs/by-name/an/ansi-cheatsheet/package.nix b/pkgs/by-name/an/ansi-cheatsheet/package.nix
index b1be1eed19c2..6e81339a863e 100644
--- a/pkgs/by-name/an/ansi-cheatsheet/package.nix
+++ b/pkgs/by-name/an/ansi-cheatsheet/package.nix
@@ -24,11 +24,15 @@ stdenv.mkDerivation {
     mkdir -p $out/bin
     cp zig-out/bin/ansi $out/bin
   '';
-  meta = with lib; {
-    description = "A cheatsheet for ansi escape codes";
+  meta = {
+    description = "A quick reference guide for ANSI escape codes";
+    longDescription = ''
+      A handy cheatsheet for quickly looking up ANSI escape codes.
+      Perfect for developers working with terminal color codes and text formatting.
+    '';
     homepage = "https://github.com/NewDawn0/ansi";
-    license = licenses.mit;
-    maintainers = [ NewDawn0 ];
-    platforms = platforms.all;
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ NewDawn0 ];
+    platforms = lib.platforms.all;
   };
 }
diff --git a/pkgs/by-name/as/ascii-weather/package.nix b/pkgs/by-name/as/ascii-weather/package.nix
index fb188d33fa11..2e047b5b45d0 100644
--- a/pkgs/by-name/as/ascii-weather/package.nix
+++ b/pkgs/by-name/as/ascii-weather/package.nix
@@ -25,11 +25,15 @@ stdenv.mkDerivation {
     mkdir -p $out/bin
     cp ascii-weather $out/bin
   '';
-  meta = with lib; {
-    description = "An ascii screensaver displaying different weather types";
+  meta = {
+    description = "An ASCII-based screensaver that shows various weather conditions";
+    longDescription = ''
+      This screensaver uses ASCII art to display different weather types.
+      It's a creative and simple way to keep your terminal lively while providing weather updates.
+    '';
     homepage = "https://github.com/NewDawn0/asciiWeather";
-    license = licenses.mit;
-    maintainers = [ NewDawn0 ];
-    platforms = platforms.all;
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ NewDawn0 ];
+    platforms = lib.platforms.all;
   };
 }
diff --git a/pkgs/by-name/cd/cd-up/package.nix b/pkgs/by-name/cd/cd-up/package.nix
index 62a7fd566d8c..8d601a91952b 100644
--- a/pkgs/by-name/cd/cd-up/package.nix
+++ b/pkgs/by-name/cd/cd-up/package.nix
@@ -30,10 +30,14 @@ stdenv.mkDerivation {
     gnumake
   ];
   buildPhase = "make build";
-  meta = with lib; {
-    description = "A fast way to go up relative directories";
+  meta = {
+    description = "A tool to navigate up directories more swiftly";
+    longDescription = ''
+      This utility allows you to move up relative directories with ease, enhancing efficiency when working in nested file systems. It simplifies navigation with fewer keystrokes.
+    '';
     homepage = "https://github.com/NewDawn0/up";
-    maintainers = with maintainers; [ NewDawn0 ];
-    license = licenses.mit;
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ NewDawn0 ];
+    platmors = lib.platforms.all;
   };
 }
diff --git a/pkgs/by-name/cl/cli-notify/package.nix b/pkgs/by-name/cl/cli-notify/package.nix
index c0d3a04663c6..58efab0b9f66 100644
--- a/pkgs/by-name/cl/cli-notify/package.nix
+++ b/pkgs/by-name/cl/cli-notify/package.nix
@@ -6,7 +6,6 @@
 buildGoModule {
   pname = "notify";
   version = "1.0.0";
-
   src = fetchFromGitHub {
     owner = "NewDawn0";
     repo = "notify";
@@ -14,11 +13,14 @@ buildGoModule {
     hash = "sha256-PnNrb5qd8qJlR3pRkgf3pgG66KqlzBjzXg1LyfKbav4=";
   };
   vendorHash = "sha256-pyNBOPzzJ+ZcIlGP0DP+MEbQt52XyqJJ/bo+OsmPwUk=";
-
-  meta = with lib; {
-    description = "Create forms and send notifications from the CLI";
+  meta = {
+    description = "A command-line utility for creating forms and sending notifications";
+    longDescription = ''
+      This tool enables users to create customizable forms and send notifications directly from the command line. It's useful for automating repetitive tasks and handling user inputs easily.
+    '';
     homepage = "https://github.com/NewDawn0/notify";
-    maintainers = with maintainers; [ NewDawn0 ];
-    license = licenses.mit;
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ NewDawn0 ];
+    platforms = lib.platforms.all;
   };
 }
diff --git a/pkgs/by-name/di/dirstack/package.nix b/pkgs/by-name/di/dirstack/package.nix
index 1e51a9e329ee..22fe3c928be1 100644
--- a/pkgs/by-name/di/dirstack/package.nix
+++ b/pkgs/by-name/di/dirstack/package.nix
@@ -14,9 +14,16 @@ let
   };
   meta = with lib; {
     description = "A cd quicklist";
+  meta = {
+    description = "A fast directory navigation tool with a quicklist";
+    longDescription = ''
+      This utility allows you to change directories quickly using a user defined list of frequently used paths.
+      It reduces the time spent on navigation and enhances workflow efficiency.
+    '';
     homepage = "https://github.com/NewDawn0/dirStack";
-    maintainers = with maintainers; [ NewDawn0 ];
-    license = licenses.mit;
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ NewDawn0 ];
+    platforms = lib.platforms.all;
   };
   pkg = rustPlatform.buildRustPackage {
     inherit meta src;
diff --git a/pkgs/by-name/ex/extract/package.nix b/pkgs/by-name/ex/extract/package.nix
index 73ab26e1155d..d109bfee0856 100644
--- a/pkgs/by-name/ex/extract/package.nix
+++ b/pkgs/by-name/ex/extract/package.nix
@@ -33,10 +33,15 @@ stdenv.mkDerivation {
     mkdir -p "$out/bin";
     cp "${src}/ex" $out/bin/ex
   '';
-  meta = with lib; {
-    description = "A wrapper around extracting common archive formats";
+  meta = {
+    description = "A command-line wrapper for extracting common archive formats";
+    longDescription = ''
+      This tool wraps around popular archive extraction commands, providing a simple interface to extract files from formats like ZIP, TAR, and more.
+      It streamlines file extraction for most pouplar archive formats.
+    '';
     homepage = "https://github.com/NewDawn0/ex";
-    license = licenses.mit;
-    maintainers = [ NewDawn0 ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ NewDawn0 ];
+    platforms = lib.platforms.all;
   };
 }
diff --git a/pkgs/by-name/ge/gen/package.nix b/pkgs/by-name/ge/gen/package.nix
index eb7eb861afc0..696fd6e7ddf2 100644
--- a/pkgs/by-name/ge/gen/package.nix
+++ b/pkgs/by-name/ge/gen/package.nix
@@ -17,11 +17,14 @@ rustPlatform.buildRustPackage {
   inherit src;
 
   cargoLock.lockFile = "${src}/Cargo.lock";
-
-  meta = with lib; {
-    description = "An extensible project generator";
-    homepage = "https://github.com/NewDawn0/gen";
-    maintainers = with maintainers; [ NewDawn0 ];
-    license = licenses.mit;
+  meta = {
+    description = "A flexible tool for generating customizable project templates";
+    longDescription = ''
+      This extensible project generator allows you to quickly set up new projects with customizable templates.
+      Ideal for users who want to automate the creation of project skeletons with personalized settings.
+    '';
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ NewDawn0 ];
+    platforms = lib.platforms.all;
   };
 }
diff --git a/pkgs/by-name/ni/nixie-clock/package.nix b/pkgs/by-name/ni/nixie-clock/package.nix
index a8b2f67a4bbe..8ff5a081e9cf 100644
--- a/pkgs/by-name/ni/nixie-clock/package.nix
+++ b/pkgs/by-name/ni/nixie-clock/package.nix
@@ -17,11 +17,16 @@ rustPlatform.buildRustPackage {
   inherit src;
 
   cargoLock.lockFile = "${src}/Cargo.lock";
+  meta = {
+    description = "A CLI clock that displays time in a Nixie tube style";
+    longDescription = ''
+      A unique command-line clock that displays the current time using Nixie tube-style digits.
+      This charming design adds a vintage touch to your terminal while providing an accurate clock.
+    '';
 
-  meta = with lib; {
-    description = "A commandline clock inside nixie tubes";
     homepage = "https://github.com/NewDawn0/nixie-clock";
-    maintainers = with maintainers; [ NewDawn0 ];
-    license = licenses.mit;
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ NewDawn0 ];
+    platforms = lib.platforms.all;
   };
 }
diff --git a/pkgs/by-name/no/note/package.nix b/pkgs/by-name/no/note/package.nix
index 141b8c9eda4f..c589a4a2621f 100644
--- a/pkgs/by-name/no/note/package.nix
+++ b/pkgs/by-name/no/note/package.nix
@@ -13,13 +13,16 @@ buildGoModule {
     rev = "e1876e4c7aec769ea3b3296d7df25175ba899652";
     hash = "sha256-mdQjtXRxh5oCz0ThsnnsujcO97yu0K8TaX6jefOpR6g=";
   };
-
   vendorHash = "sha256-kzMvksDjhqKlHvBwl0spOApFKHKM7lm0WG2hifP6+Ro=";
-
-  meta = with lib; {
-    description = "A tool for taking temporary notes";
+  meta = {
+    description = "A lightweight tool for capturing short-term notes";
+    longDescription = ''
+      This tool is designed for quick note-taking.
+      It's perfect for jotting down temporary ideas or reminders from the command line without leaving any clutter.
+    '';
     homepage = "https://github.com/NewDawn0/note";
-    maintainers = with maintainers; [ NewDawn0 ];
-    license = licenses.mit;
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ NewDawn0 ];
+    platforms = lib.platforms.all;
   };
 }
diff --git a/pkgs/by-name/sh/shredder/package.nix b/pkgs/by-name/sh/shredder/package.nix
index 99482942429a..25ffae59813b 100644
--- a/pkgs/by-name/sh/shredder/package.nix
+++ b/pkgs/by-name/sh/shredder/package.nix
@@ -12,10 +12,15 @@ buildGoModule {
     hash = "sha256-T/IVEutcEnMkMHiM2KEp4d8UzA06xsYbeMvRnBj2Me8=";
   };
   vendorHash = null;
-  meta = with lib; {
-    description = "Secure file deletion for the paranoid ones";
+  meta = {
+    description = "A tool for securely deleting files to ensure privacy";
+    longDescription = ''
+      This tool securely deletes files, ensuring they cannot be recovered.
+      Ideal for users who require extra privacy and need to ensure sensitive data is completely erased from their system.
+    '';
     homepage = "https://github.com/NewDawn0/shredder";
-    maintainers = with maintainers; [ NewDawn0 ];
-    license = licenses.mit;
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ NewDawn0 ];
+    platforms = lib.platforms.all;
   };
 }
diff --git a/pkgs/by-name/tr/translate/package.nix b/pkgs/by-name/tr/translate/package.nix
index 068c4b0f97e6..a9c9a416cdfc 100644
--- a/pkgs/by-name/tr/translate/package.nix
+++ b/pkgs/by-name/tr/translate/package.nix
@@ -23,11 +23,15 @@ rustPlatform.buildRustPackage {
   buildInputs = [
     libiconv
   ] ++ lib.optional stdenv.hostPlatform.isDarwin darwin.apple_sdk.frameworks.SystemConfiguration;
-
-  meta = with lib; {
-    description = "A cli translator using Google Translate";
+  meta = {
+    description = "A command-line translator powered by Google Translate";
+    longDescription = ''
+      This command-line tool leverages Google Translate to translate text quickly between languages.
+      It can be used to translate command-line output, allowing users to work with any language from the terminal.
+    '';
     homepage = "https://github.com/NewDawn0/tl";
-    license = licenses.mit;
-    maintainers = with maintainers; [ NewDawn0 ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ NewDawn0 ];
+    platforms = lib.platforms.all;
   };
 }
diff --git a/pkgs/by-name/vo/vocab/package.nix b/pkgs/by-name/vo/vocab/package.nix
index 986334626af4..e9946ee85d81 100644
--- a/pkgs/by-name/vo/vocab/package.nix
+++ b/pkgs/by-name/vo/vocab/package.nix
@@ -15,11 +15,15 @@ python3Packages.buildPythonPackage {
     rev = "e1c11d2570b5f9e8d1a18652391cb6ab7623c574";
     hash = "sha256-3aPc+ivec8M+iD8ZDL+rWJrL+2jVhmcp2Bdc9jxpi3Y=";
   };
-
-  meta = with lib; {
-    description = "Learn vocabulary efficiently using the CLI";
+  meta = {
+    description = "An efficient CLI-based tool for vocabulary learning";
+    longDescription = ''
+      This command-line tool helps you learn and memorize vocabulary efficiently.
+      It provides a simple way to learn vocabulary from a file, with autocorrection and automatic translation.
+    '';
     homepage = "https://github.com/NewDawn0/vocab";
-    maintainers = with maintainers; [ NewDawn0 ];
-    license = licenses.mit;
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ NewDawn0 ];
+    platforms = lib.platforms.all;
   };
 }

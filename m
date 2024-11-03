From: "Mukund Lakshman" <me@yaymukund.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] [teensy-loader-cli] add darwin build
Date: Sun, 03 Nov 2024 17:51:45 +0000
Message-ID: <353447.patch.32b45fbf84e4@nixpkgs.nixlore.dev>
In-Reply-To: <353447@nixpkgs.nixlore.dev>
References: <353447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353447/commits/32b45fbf84e45dac3518264eadd690d786ca0f06
X-GitHub-Login: yaymukund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../embedded/teensy-loader-cli/darwin.patch        | 11 +++++++++++
 .../embedded/teensy-loader-cli/default.nix         | 14 +++++++++++---
 pkgs/top-level/all-packages.nix                    |  4 +++-
 3 files changed, 25 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/development/embedded/teensy-loader-cli/darwin.patch

diff --git a/pkgs/development/embedded/teensy-loader-cli/darwin.patch b/pkgs/development/embedded/teensy-loader-cli/darwin.patch
new file mode 100644
index 000000000000..f72f9b04f7ea
--- /dev/null
+++ b/pkgs/development/embedded/teensy-loader-cli/darwin.patch
@@ -0,0 +1,11 @@
+--- teensy-cli-loader/Makefile
++++ teensy-cli-loader/Makefile
+@@ -1,6 +1,6 @@
+-OS ?= LINUX
++#OS ?= LINUX
+ #OS ?= WINDOWS
+-#OS ?= MACOSX
++OS ?= MACOSX
+ #OS ?= BSD
+ 
+ # uncomment this to use libusb on Macintosh, instead of Apple's HID manager via IOKit
diff --git a/pkgs/development/embedded/teensy-loader-cli/default.nix b/pkgs/development/embedded/teensy-loader-cli/default.nix
index 19f7051f0a30..d3526da5b651 100644
--- a/pkgs/development/embedded/teensy-loader-cli/default.nix
+++ b/pkgs/development/embedded/teensy-loader-cli/default.nix
@@ -4,6 +4,8 @@
 , go-md2man
 , installShellFiles
 , libusb-compat-0_1
+, IOKit
+, xcbuild
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -22,9 +24,15 @@ stdenv.mkDerivation (finalAttrs: {
     installShellFiles
   ];
 
-  buildInputs = [
-    libusb-compat-0_1
-  ];
+  buildInputs =
+    if stdenv.isDarwin then [
+      IOKit
+      xcbuild
+    ] else [
+      libusb-compat-0_1
+    ];
+
+  patches = lib.optional stdenv.isDarwin ./darwin.patch;
 
   installPhase = ''
     runHook preInstall
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 169919e3fc3a..19737d04db6e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18372,7 +18372,9 @@ with pkgs;
 
   teensyduino = arduino-core.override { withGui = true; withTeensyduino = true; };
 
-  teensy-loader-cli = callPackage ../development/embedded/teensy-loader-cli { };
+  teensy-loader-cli = callPackage ../development/embedded/teensy-loader-cli {
+    inherit (darwin.apple_sdk.frameworks) IOKit;
+  };
 
   tytools = libsForQt5.callPackage ../development/embedded/tytools { };
 

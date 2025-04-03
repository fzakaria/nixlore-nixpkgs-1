From: "Michael Raitza" <spacefrogg-git@spacefrogg.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] factor-lang: 0.99 -> 0.100
Date: Thu, 03 Apr 2025 20:26:41 +0000
Message-ID: <395848.patch.812a744582c4@nixpkgs.nixlore.dev>
In-Reply-To: <395848@nixpkgs.nixlore.dev>
References: <395848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395848/commits/812a744582c45aa1b85151fa921894b8e6683fec
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Keep 0.99 around as they are not 100% backwards compatible.

Fixes #393387
---
 pkgs/development/compilers/factor-lang/0.100.nix    |  9 +++++++++
 pkgs/development/compilers/factor-lang/0.99.nix     |  9 +++++++++
 .../development/compilers/factor-lang/unwrapped.nix | 10 +++++-----
 pkgs/top-level/all-packages.nix                     | 13 +++++++++++--
 pkgs/top-level/factor-packages.nix                  |  3 ++-
 5 files changed, 36 insertions(+), 8 deletions(-)
 create mode 100644 pkgs/development/compilers/factor-lang/0.100.nix
 create mode 100644 pkgs/development/compilers/factor-lang/0.99.nix

diff --git a/pkgs/development/compilers/factor-lang/0.100.nix b/pkgs/development/compilers/factor-lang/0.100.nix
new file mode 100644
index 000000000000..64751dad76a9
--- /dev/null
+++ b/pkgs/development/compilers/factor-lang/0.100.nix
@@ -0,0 +1,9 @@
+{ callPackage, fetchurl }:
+
+callPackage ./unwrapped.nix (rec {
+  version = "0.100";
+  src = fetchurl {
+    url = "https://downloads.factorcode.org/releases/${version}/factor-src-${version}.zip";
+    hash = "sha256-ei1x6mgEoDVe1mKfoWSGC9RgZCONovAPYfIdAlOGi+0=";
+  };
+})
diff --git a/pkgs/development/compilers/factor-lang/0.99.nix b/pkgs/development/compilers/factor-lang/0.99.nix
new file mode 100644
index 000000000000..88c234213af9
--- /dev/null
+++ b/pkgs/development/compilers/factor-lang/0.99.nix
@@ -0,0 +1,9 @@
+{ callPackage, fetchurl }:
+
+callPackage ./unwrapped.nix (rec {
+  version = "0.99";
+  src = fetchurl {
+    url = "https://downloads.factorcode.org/releases/${version}/factor-src-${version}.zip";
+    sha256 = "f5626bb3119bd77de9ac3392fdbe188bffc26557fab3ea34f7ca21e372a8443e";
+  };
+})
diff --git a/pkgs/development/compilers/factor-lang/unwrapped.nix b/pkgs/development/compilers/factor-lang/unwrapped.nix
index 8d7b6dae6661..a8b733a0a2bd 100644
--- a/pkgs/development/compilers/factor-lang/unwrapped.nix
+++ b/pkgs/development/compilers/factor-lang/unwrapped.nix
@@ -8,16 +8,16 @@
   ncurses,
   tzdata,
   unzip,
+
+  # Version-specific attributes
+  version,
+  src,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "factor-lang";
-  version = "0.99";
 
-  src = fetchurl {
-    url = "https://downloads.factorcode.org/releases/${finalAttrs.version}/factor-src-${finalAttrs.version}.zip";
-    sha256 = "f5626bb3119bd77de9ac3392fdbe188bffc26557fab3ea34f7ca21e372a8443e";
-  };
+  inherit src version;
 
   patches = [
     # Use full path to image while bootstrapping
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2a732d145d65..ccc01130c6bb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9272,8 +9272,17 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) Carbon OpenGL;
   };
 
-  factorPackages = callPackage ./factor-packages.nix { };
-  factor-lang = factorPackages.factor-lang;
+  factorPackages-0_99 = callPackage ./factor-packages.nix {
+    factor-unwrapped = callPackage ../development/compilers/factor-lang/0.99.nix { };
+  };
+  factorPackages-0_100 = callPackage ./factor-packages.nix {
+    factor-unwrapped = callPackage ../development/compilers/factor-lang/0.100.nix { };
+  };
+  factorPackages = factorPackages-0_100;
+
+  factor-lang-0_99 = factorPackages-0_99.factor-lang;
+  factor-lang-0_100 = factorPackages-0_100.factor-lang;
+  factor-lang = factor-lang-0_100;
 
   far2l = callPackage ../applications/misc/far2l {
     inherit (darwin.apple_sdk.frameworks)
diff --git a/pkgs/top-level/factor-packages.nix b/pkgs/top-level/factor-packages.nix
index eae05e694130..5ddc4ad86599 100644
--- a/pkgs/top-level/factor-packages.nix
+++ b/pkgs/top-level/factor-packages.nix
@@ -1,6 +1,7 @@
 {
   lib,
   pkgs,
+  factor-unwrapped,
   overrides ? (self: super: { }),
 }:
 
@@ -17,7 +18,7 @@ let
           { };
       buildFactorVocab = callPackage ../development/compilers/factor-lang/mk-vocab.nix { };
 
-      factor-unwrapped = callPackage ../development/compilers/factor-lang/unwrapped.nix { };
+      inherit factor-unwrapped;
 
       factor-lang = callPackage ../development/compilers/factor-lang/wrapper.nix { };
       factor-no-gui = callPackage ../development/compilers/factor-lang/wrapper.nix {

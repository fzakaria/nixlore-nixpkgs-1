From: "useranon350" <useranon350@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update Arcan and associated packages. Temporarily disable libunwind.
Date: Sat, 01 Jun 2024 21:17:32 +0000
Message-ID: <316517.patch.1812de6f6a4e@nixpkgs.nixlore.dev>
In-Reply-To: <316517@nixpkgs.nixlore.dev>
References: <316517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316517/commits/1812de6f6a4e59f528191307241645aac1eff12c
X-GitHub-Login: useranon350
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/arcan/package.nix  | 23 +++++++++++++----------
 pkgs/by-name/ca/cat9/package.nix   |  6 +++---
 pkgs/by-name/du/durden/package.nix |  6 +++---
 pkgs/by-name/xa/xarcan/package.nix |  6 +++---
 4 files changed, 22 insertions(+), 19 deletions(-)

diff --git a/pkgs/by-name/ar/arcan/package.nix b/pkgs/by-name/ar/arcan/package.nix
index ce4fc7256b77..1a4d6512f614 100644
--- a/pkgs/by-name/ar/arcan/package.nix
+++ b/pkgs/by-name/ar/arcan/package.nix
@@ -24,6 +24,7 @@
 , libjpeg
 , libusb1
 , libuvc
+, libunwind
 , libvlc
 , libvncserver
 , libxcb
@@ -57,12 +58,12 @@ let
   allSources = {
     letoram-arcan = {
       pname = "arcan";
-      version = "0.6.2.1-unstable-2023-11-18";
+      version = "0.6.3.0-unstable-2024-06-01";
       src = fetchFromGitHub {
         owner = "letoram";
         repo = "arcan";
-        rev = "0950ee236f96a555729498d0fdf91c16901037f5";
-        hash = "sha256-TxadRlidy4KRaQ4HunPO6ISJqm6JwnMRM8y6dX6vqJ4=";
+        rev = "1f9b22fad18f5b1fd4994699538458501dda2db7";
+        hash = "sha256-Foi8UF3kB5eOX89R/m2bx6yXGnwI/e+fREF/G4NrzPo=";
       };
     };
     letoram-openal-src = fetchFromGitHub {
@@ -74,20 +75,20 @@ let
     libuvc-src = fetchFromGitHub {
       owner = "libuvc";
       repo = "libuvc";
-      rev = "68d07a00e11d1944e27b7295ee69673239c00b4b";
-      hash = "sha256-IdV18mnPTDBODpS1BXl4ulkFyf1PU2ZmuVGNOIdQwzE=";
+      rev = "047920bcdfb1dac42424c90de5cc77dfc9fba04d";
+      hash = "sha256-Ds4N9ezdO44eBszushQVvK0SUVDwxGkUty386VGqbT0=";
     };
     luajit-src = fetchFromGitHub {
       owner = "LuaJIT";
       repo = "LuaJIT";
-      rev = "656ecbcf8f669feb94e0d0ec4b4f59190bcd2e48";
-      hash = "sha256-/gGQzHgYuWGqGjgpEl18Rbh3Sx2VP+zLlx4N9/hbYLc=";
+      rev = "4a22050df9e76a28ef904382e4b4c69578973cd5";
+      hash = "sha256-H9xWEh/g23xaoyQ8B5pxM76V+MFLTwQ+BgSFk04r4C0=";
     };
     tracy-src = fetchFromGitHub {
-      owner = "wolfpld";
+      owner = "letoram";
       repo = "tracy";
-      rev = "93537dff336e0796b01262e8271e4d63bf39f195";
-      hash = "sha256-FNB2zTbwk8hMNmhofz9GMts7dvH9phBRVIdgVjRcyQM=";
+      rev = "5b3513d9838317bfc0e72344b94aa4443943c2fd";
+      hash = "sha256-hUdYC4ziQ7V7T7k99MERp81F5mPHzFtPFrqReWsTjOQ=";
     };
   };
 in
@@ -122,6 +123,7 @@ stdenv.mkDerivation (finalAttrs: {
     libffi
     libjpeg
     libusb1
+    libunwind
     libuvc
     libvlc
     libvncserver
@@ -192,6 +194,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "STATIC_LIBUVC" useStaticLibuvc)
     (lib.cmakeBool "STATIC_SQLite3" useStaticSqlite)
     (lib.cmakeBool "ENABLE_TRACY" useTracy)
+    (lib.cmakeBool "TRACY_LIBUNWIND_BACKTRACE" false)
     "../src"
   ];
 
diff --git a/pkgs/by-name/ca/cat9/package.nix b/pkgs/by-name/ca/cat9/package.nix
index dac6f85656dc..76c511143a27 100644
--- a/pkgs/by-name/ca/cat9/package.nix
+++ b/pkgs/by-name/ca/cat9/package.nix
@@ -5,13 +5,13 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "cat9";
-  version = "unstable-2023-11-06";
+  version = "unstable-2023-06-01";
 
   src = fetchFromGitHub {
     owner = "letoram";
     repo = "cat9";
-    rev = "a807776a85237ab0bdd0a712fb33c176fc295e30";
-    hash = "sha256-OlH8FgVBk76Qw+5mnsrryXOL9GbPJWlwUGtYlLuAPxQ=";
+    rev = "a34da77d186163b886049c7d85e812200b80d83d";
+    hash = "sha256-DEEbWyEi/Ba7bXWkjRQR4aG/uZSGz5lN5eaDy8TeWRA=";
   };
 
   dontConfigure = true;
diff --git a/pkgs/by-name/du/durden/package.nix b/pkgs/by-name/du/durden/package.nix
index 3d72e132964a..947dcdae467f 100644
--- a/pkgs/by-name/du/durden/package.nix
+++ b/pkgs/by-name/du/durden/package.nix
@@ -5,13 +5,13 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "durden";
-  version = "unstable-2023-10-23";
+  version = "unstable-2024-06-01";
 
   src = fetchFromGitHub {
     owner = "letoram";
     repo = "durden";
-    rev = "347dba6da011bbaa70c6edaf82a2d915f4057db3";
-    hash = "sha256-iNf7fOzz7mf1CXG5leCenkSTrdCc9/KL8VLw8gUIyKE=";
+    rev = "ea65224f268b590a9cc28bfb27e146e3c2b4e0d0";
+    hash = "sha256-1TS/57Ig9OCQEBQ0vj+YbWgOZh/YTR1yRfcWJkBnpLI=";
   };
 
   dontConfigure = true;
diff --git a/pkgs/by-name/xa/xarcan/package.nix b/pkgs/by-name/xa/xarcan/package.nix
index d2c06e36038a..7cec08273722 100644
--- a/pkgs/by-name/xa/xarcan/package.nix
+++ b/pkgs/by-name/xa/xarcan/package.nix
@@ -39,13 +39,13 @@
 
 stdenv.mkDerivation (finalPackages: {
   pname = "xarcan";
-  version = "0-unstable-2024-05-11";
+  version = "0-unstable-2024-06-01";
 
   src = fetchFromGitHub {
     owner = "letoram";
     repo = "xarcan";
-    rev = "ecc4d0a6408dfeb19934e3bfd4c382b0862c03b4";
-    hash = "sha256-PmaoeemQpin5NN8I6JYOumP+PrzkyTYrqAyxxwBO9K0=";
+    rev = "ebb46609315d95fb286009310de11b03f7333022";
+    hash = "sha256-XXA5c/yV6QaPiz1LHWkb+Tm6Wmead8EndkSk3onvrcs=";
   };
 
   nativeBuildInputs = [

From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] treewide: pin to flutter 3.29 for unpinned packages
Date: Thu, 05 Dec 2024 03:06:43 +0000
Message-ID: <361950.patch.e3f95aac645b@nixpkgs.nixlore.dev>
In-Reply-To: <361950@nixpkgs.nixlore.dev>
References: <361950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361950/commits/e3f95aac645b3a73b21dc2fcea194691f3f1804e
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cw/cwtch-ui/package.nix           | 4 ++--
 pkgs/by-name/fi/finamp/package.nix             | 4 ++--
 pkgs/by-name/fi/firmware-updater/package.nix   | 5 ++---
 pkgs/by-name/ho/hover/package.nix              | 4 ++--
 pkgs/by-name/qu/quickgui/package.nix           | 4 ++--
 pkgs/desktops/expidus/calculator/default.nix   | 4 ++--
 pkgs/desktops/expidus/file-manager/default.nix | 4 ++--
 7 files changed, 14 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/cw/cwtch-ui/package.nix b/pkgs/by-name/cw/cwtch-ui/package.nix
index 957ff202c818..97199ed5092f 100644
--- a/pkgs/by-name/cw/cwtch-ui/package.nix
+++ b/pkgs/by-name/cw/cwtch-ui/package.nix
@@ -1,7 +1,7 @@
 {
   cwtch,
   fetchgit,
-  flutter,
+  flutter329,
   lib,
   tor,
 }:
@@ -10,7 +10,7 @@ let
     tor
   ];
 in
-flutter.buildFlutterApplication rec {
+flutter329.buildFlutterApplication rec {
   pname = "cwtch-ui";
   version = "1.15.5";
   # This Gitea instance has archive downloads disabled, so: fetchgit
diff --git a/pkgs/by-name/fi/finamp/package.nix b/pkgs/by-name/fi/finamp/package.nix
index d083de8340f4..2ea1b566606d 100644
--- a/pkgs/by-name/fi/finamp/package.nix
+++ b/pkgs/by-name/fi/finamp/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  flutter,
+  flutter329,
   mpv-unwrapped,
   patchelf,
   fetchFromGitHub,
@@ -11,7 +11,7 @@
 let
   version = "0.9.15-beta";
 in
-flutter.buildFlutterApplication {
+flutter329.buildFlutterApplication {
   inherit version;
   pname = "finamp";
   src = fetchFromGitHub {
diff --git a/pkgs/by-name/fi/firmware-updater/package.nix b/pkgs/by-name/fi/firmware-updater/package.nix
index ec75a2e8eb65..7208ab8d74ae 100644
--- a/pkgs/by-name/fi/firmware-updater/package.nix
+++ b/pkgs/by-name/fi/firmware-updater/package.nix
@@ -1,11 +1,10 @@
 {
   lib,
-  writeText,
-  flutter,
+  flutter329,
   fetchFromGitHub,
 }:
 
-flutter.buildFlutterApplication rec {
+flutter329.buildFlutterApplication rec {
   pname = "firmware-updater";
   version = "0-unstable-2024-20-11";
 
diff --git a/pkgs/by-name/ho/hover/package.nix b/pkgs/by-name/ho/hover/package.nix
index 140be9ca8ddf..efbc75daa405 100644
--- a/pkgs/by-name/ho/hover/package.nix
+++ b/pkgs/by-name/ho/hover/package.nix
@@ -13,7 +13,7 @@
   makeWrapper,
   gcc,
   go,
-  flutter,
+  flutter329,
 }:
 
 let
@@ -94,7 +94,7 @@ buildFHSEnv {
     [
       binutils
       dejavu_fonts
-      flutter
+      flutter329
       gcc
       go
       hover
diff --git a/pkgs/by-name/qu/quickgui/package.nix b/pkgs/by-name/qu/quickgui/package.nix
index 2080dc8be4e5..aa814de17612 100644
--- a/pkgs/by-name/qu/quickgui/package.nix
+++ b/pkgs/by-name/qu/quickgui/package.nix
@@ -3,10 +3,10 @@
   makeDesktopItem,
   copyDesktopItems,
   lib,
-  flutter,
+  flutter329,
   quickemu,
 }:
-flutter.buildFlutterApplication rec {
+flutter329.buildFlutterApplication rec {
   pname = "quickgui";
   version = "1.2.10";
   src = fetchFromGitHub {
diff --git a/pkgs/desktops/expidus/calculator/default.nix b/pkgs/desktops/expidus/calculator/default.nix
index 528d77648b5f..e6831ede2348 100644
--- a/pkgs/desktops/expidus/calculator/default.nix
+++ b/pkgs/desktops/expidus/calculator/default.nix
@@ -1,9 +1,9 @@
 {
   lib,
-  flutter,
+  flutter329,
   fetchFromGitHub,
 }:
-flutter.buildFlutterApplication rec {
+flutter329.buildFlutterApplication rec {
   pname = "expidus-calculator";
   version = "0.1.1-alpha";
 
diff --git a/pkgs/desktops/expidus/file-manager/default.nix b/pkgs/desktops/expidus/file-manager/default.nix
index b32b84d10999..6c3e95fe0294 100644
--- a/pkgs/desktops/expidus/file-manager/default.nix
+++ b/pkgs/desktops/expidus/file-manager/default.nix
@@ -1,9 +1,9 @@
 {
   lib,
-  flutter,
+  flutter329,
   fetchFromGitHub,
 }:
-flutter.buildFlutterApplication rec {
+flutter329.buildFlutterApplication rec {
   pname = "expidus-file-manager";
   version = "0.2.1";
 

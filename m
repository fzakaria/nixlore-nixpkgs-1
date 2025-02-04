From: "Tert0" <tert0byte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] swaylock,swaybg: fix svg support
Date: Tue, 04 Feb 2025 20:18:03 +0000
Message-ID: <379409.patch.cb6015ab3283@nixpkgs.nixlore.dev>
In-Reply-To: <379409@nixpkgs.nixlore.dev>
References: <379409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379409/commits/cb6015ab32833e8c9af903f897a13bd9fa912125
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9051c1273dab6893e0a84eecb4b6dfeaad49487a)
---
 pkgs/by-name/sw/swaybg/package.nix   | 7 ++++++-
 pkgs/by-name/sw/swaylock/package.nix | 7 ++++++-
 2 files changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sw/swaybg/package.nix b/pkgs/by-name/sw/swaybg/package.nix
index 61632dffe77b..c65abd5bd7ca 100644
--- a/pkgs/by-name/sw/swaybg/package.nix
+++ b/pkgs/by-name/sw/swaybg/package.nix
@@ -11,6 +11,8 @@
   cairo,
   gdk-pixbuf,
   wayland-scanner,
+  wrapGAppsNoGuiHook,
+  librsvg
 }:
 
 stdenv.mkDerivation rec {
@@ -20,7 +22,7 @@ stdenv.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "swaywm";
     repo = "swaybg";
-    rev = "v${version}";
+    tag = "v${version}";
     hash = "sha256-IJcPSBJErf8Dy9YhYAc9eg/llgaaLZCQSB0Brof+kpg=";
   };
 
@@ -32,12 +34,15 @@ stdenv.mkDerivation rec {
     pkg-config
     scdoc
     wayland-scanner
+    wrapGAppsNoGuiHook
+    gdk-pixbuf
   ];
   buildInputs = [
     wayland
     wayland-protocols
     cairo
     gdk-pixbuf
+    librsvg
   ];
 
   mesonFlags = [
diff --git a/pkgs/by-name/sw/swaylock/package.nix b/pkgs/by-name/sw/swaylock/package.nix
index dd0730b291b6..b575c35be975 100644
--- a/pkgs/by-name/sw/swaylock/package.nix
+++ b/pkgs/by-name/sw/swaylock/package.nix
@@ -13,6 +13,8 @@
   cairo,
   gdk-pixbuf,
   pam,
+  wrapGAppsNoGuiHook,
+  librsvg
 }:
 
 stdenv.mkDerivation rec {
@@ -22,7 +24,7 @@ stdenv.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "swaywm";
     repo = "swaylock";
-    rev = "v${version}";
+    tag = "v${version}";
     hash = "sha256-1+AXxw1gH0SKAxUa0JIhSzMbSmsfmBPCBY5IKaYtldg=";
   };
 
@@ -34,6 +36,8 @@ stdenv.mkDerivation rec {
     pkg-config
     scdoc
     wayland-scanner
+    wrapGAppsNoGuiHook
+    gdk-pixbuf
   ];
   buildInputs = [
     wayland
@@ -42,6 +46,7 @@ stdenv.mkDerivation rec {
     cairo
     gdk-pixbuf
     pam
+    librsvg
   ];
 
   mesonFlags = [

From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ciano: remove arguments in top-level
Date: Sun, 13 Oct 2024 13:39:59 +0000
Message-ID: <348265.patch.2e1e7a11928d@nixpkgs.nixlore.dev>
In-Reply-To: <348265@nixpkgs.nixlore.dev>
References: <348265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348265/commits/2e1e7a11928d8e3ef39a4aab4a01f19bdc7c1ccf
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/ciano/default.nix | 13 ++++++++-----
 pkgs/top-level/all-packages.nix              |  6 +-----
 2 files changed, 9 insertions(+), 10 deletions(-)

diff --git a/pkgs/applications/graphics/ciano/default.nix b/pkgs/applications/graphics/ciano/default.nix
index 1106bd958194..e6c212d4bbce 100644
--- a/pkgs/applications/graphics/ciano/default.nix
+++ b/pkgs/applications/graphics/ciano/default.nix
@@ -3,17 +3,20 @@
 , fetchFromGitHub
 , desktop-file-utils
 , ffmpeg
-, granite
-, gtk
+, pantheon
+, gtk3
 , imagemagick
 , meson
 , ninja
 , pkg-config
-, python
+, python3
 , vala
 , wrapGAppsHook3
 }:
 
+let
+  inherit (pantheon) granite;
+in
 stdenv.mkDerivation rec {
   pname = "ciano";
   version = "0.2.4";
@@ -30,7 +33,7 @@ stdenv.mkDerivation rec {
     meson
     ninja
     pkg-config
-    python
+    python3
     vala
     wrapGAppsHook3
   ];
@@ -39,7 +42,7 @@ stdenv.mkDerivation rec {
     ffmpeg
     imagemagick
     granite
-    gtk
+    gtk3
   ];
 
   postPatch = ''
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b15df4f0cfde..99bab3c0f5a1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4200,11 +4200,7 @@ with pkgs;
 
   burpsuite = callPackage ../tools/networking/burpsuite { };
 
-  ciano = callPackage ../applications/graphics/ciano {
-    inherit (pantheon) granite;
-    python = python3;
-    gtk = gtk3;
-  };
+  ciano = callPackage ../applications/graphics/ciano { };
 
   c3d = callPackage ../applications/graphics/c3d {
     inherit (darwin.apple_sdk.frameworks) Cocoa;

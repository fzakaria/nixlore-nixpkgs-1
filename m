From: "Marie Ramlow" <me@nycode.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] obs-studio: 31.0.4 -> 31.1.0
Date: Tue, 08 Jul 2025 08:57:10 +0000
Message-ID: <423434.patch.adfc7413c026@nixpkgs.nixlore.dev>
In-Reply-To: <423434@nixpkgs.nixlore.dev>
References: <423434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423434/commits/adfc7413c0269e12cc689e6deb745bd050c027cb
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/obsproject/obs-studio/releases/tag/31.1.0
---
 pkgs/applications/video/obs-studio/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/video/obs-studio/default.nix b/pkgs/applications/video/obs-studio/default.nix
index c9e07022bcd0..87231c8bc4ab 100644
--- a/pkgs/applications/video/obs-studio/default.nix
+++ b/pkgs/applications/video/obs-studio/default.nix
@@ -60,6 +60,7 @@
   libvpl,
   qrcodegencpp,
   nix-update-script,
+  extra-cmake-modules,
 }:
 
 let
@@ -81,13 +82,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "obs-studio";
-  version = "31.0.4";
+  version = "31.1.0";
 
   src = fetchFromGitHub {
     owner = "obsproject";
     repo = "obs-studio";
     rev = finalAttrs.version;
-    hash = "sha256-YxBPVXin8oJlo++oJogY1WMamIJmRqtSmKZDBsIZPU4=";
+    hash = "sha256-espGKoKldgjWoCEE+Xor7+N5N86HvWCf0V18tb8GaC8=";
     fetchSubmodules = true;
   };
 
@@ -107,6 +108,7 @@ stdenv.mkDerivation (finalAttrs: {
       pkg-config
       wrapGAppsHook3
       wrapQtAppsHook
+      extra-cmake-modules
     ]
     ++ optional scriptingSupport swig
     ++ optional cudaSupport autoAddDriverRunpath;

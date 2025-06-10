From: "Arnout Engelen" <arnout@bzzt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gst_all_1.gst-devtools: update static-files dependency
Date: Tue, 10 Jun 2025 13:02:01 +0000
Message-ID: <415568.patch.fbda3e311c78@nixpkgs.nixlore.dev>
In-Reply-To: <415568@nixpkgs.nixlore.dev>
References: <415568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415568/commits/fbda3e311c78590b7d623240e69f116fea97d0a3
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To include https://github.com/static-files-rs/static-files/pull/14
---
 .../libraries/gstreamer/devtools/default.nix      | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/gstreamer/devtools/default.nix b/pkgs/development/libraries/gstreamer/devtools/default.nix
index 79f0c59b727b..aaa3770b6257 100644
--- a/pkgs/development/libraries/gstreamer/devtools/default.nix
+++ b/pkgs/development/libraries/gstreamer/devtools/default.nix
@@ -41,9 +41,13 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
-    inherit (finalAttrs) src cargoRoot;
+    inherit (finalAttrs)
+      src
+      patches
+      cargoRoot
+      ;
     name = "gst-devtools-${finalAttrs.version}";
-    hash = "sha256-p26jeKRDSPTgQzf4ckhLPSFa8RKsgkjUEXJG8IlPPZo=";
+    hash = "sha256-GLxevEwoTgS7kmDlul0AA2wIFRY7js8Ij4UIu1ZQf8I=";
   };
 
   patches = [
@@ -54,6 +58,13 @@ stdenv.mkDerivation (finalAttrs: {
       stripLen = 2;
       hash = "sha256-CpBFTmdn+VO6ZeNe6NZR6ELvakZqQdaF3o3G5TSDuUU=";
     })
+    # dots-viewer: sort static files
+    # https://gitlab.freedesktop.org/gstreamer/gstreamer/-/merge_requests/9208
+    (fetchpatch {
+      url = "https://gitlab.freedesktop.org/gstreamer/gstreamer/-/commit/b3099f78775eab1ac19a9e163c0386e01e74b768.patch";
+      stripLen = 2;
+      hash = "sha256-QRHqbZ6slYcwGl+o9Oi4jV+ANMorCED4cQV5qDS74eg=";
+    })
   ];
 
   depsBuildBuild = [

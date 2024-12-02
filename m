From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] obs-studio: fix lossless audio support
Date: Mon, 02 Dec 2024 00:50:43 +0000
Message-ID: <360925.patch.3097041404ec@nixpkgs.nixlore.dev>
In-Reply-To: <360925@nixpkgs.nixlore.dev>
References: <360925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360925/commits/3097041404ec5505a03c16990b9c1508146c85b6
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds patch from upstream to fix lossless audio support due to an
incompatibility with ffmpeg 7.1.

Fixes #356683.
---
 pkgs/applications/video/obs-studio/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/applications/video/obs-studio/default.nix b/pkgs/applications/video/obs-studio/default.nix
index ebe293597606..5dff164084de 100644
--- a/pkgs/applications/video/obs-studio/default.nix
+++ b/pkgs/applications/video/obs-studio/default.nix
@@ -95,6 +95,13 @@ stdenv.mkDerivation (finalAttrs: {
       stripLen = 1;
       hash = "sha256-7SDBRr9G40b9DfbgdaYJxTeiDSLUfVixtMtM3cLTVZs=";
     })
+
+    # Fix lossless audio, ffmpeg 7,1 compatibility issue
+    (fetchpatch {
+      name = "fix-lossless-audio.patch";
+      url = "https://github.com/obsproject/obs-studio/commit/dfc3a69c5276edf84c933035ff2a7e278fa13c9a.patch";
+      hash = "sha256-wiF3nolBpZKp7LR7NloNfJ+v4Uq/nBgwCVoKZX+VEMA=";
+    })
   ];
 
   nativeBuildInputs = [

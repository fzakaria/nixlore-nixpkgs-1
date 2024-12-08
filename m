From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] obs-studio: fix lossless audio support
Date: Sun, 08 Dec 2024 12:03:35 +0000
Message-ID: <363188.patch.514e97d4835a@nixpkgs.nixlore.dev>
In-Reply-To: <363188@nixpkgs.nixlore.dev>
References: <363188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363188/commits/514e97d4835a508d39fc5186ed77381023c8932f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds patch from upstream to fix lossless audio support due to an
incompatibility with ffmpeg 7.1.

Fixes #356683.

(cherry picked from commit 3097041404ec5505a03c16990b9c1508146c85b6)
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

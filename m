From: =?utf-8?q?Francis_Gagn=C3=A9?= <fragag1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] vgmstream: Remove jansson from buildInputs
Date: Thu, 17 Apr 2025 05:33:49 +0000
Message-ID: <399389.patch.e708f7183972@nixpkgs.nixlore.dev>
In-Reply-To: <399389@nixpkgs.nixlore.dev>
References: <399389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399389/commits/e708f7183972d3b701597994debe9b94b31ad0dc
X-GitHub-Login: FraGag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

vgmstream no longer uses jansson: https://github.com/vgmstream/vgmstream/commit/f28cd1ada9e4e28b5bd6a095647074e4ddcf285c
---
 pkgs/by-name/vg/vgmstream/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/vg/vgmstream/package.nix b/pkgs/by-name/vg/vgmstream/package.nix
index d322f6371f30..0976107cab9f 100644
--- a/pkgs/by-name/vg/vgmstream/package.nix
+++ b/pkgs/by-name/vg/vgmstream/package.nix
@@ -10,7 +10,6 @@
   ffmpeg,
   libvorbis,
   libao,
-  jansson,
   speex,
   nix-update-script,
   buildAudaciousPlugin ? false, # only build cli by default, pkgs.audacious-plugins sets this to enable plugin support
@@ -45,7 +44,6 @@ stdenv.mkDerivation rec {
     ffmpeg
     libvorbis
     libao
-    jansson
     speex
   ] ++ lib.optional buildAudaciousPlugin audacious-bare;
 

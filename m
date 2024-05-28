From: "Philipp Jungkamp" <p.jungkamp@gmx.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jellyfin: Add /run/opengl-driver to runtimeDeps
Date: Tue, 28 May 2024 17:43:57 +0000
Message-ID: <315415.patch.66c1a8fdd1d4@nixpkgs.nixlore.dev>
In-Reply-To: <315415@nixpkgs.nixlore.dev>
References: <315415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315415/commits/66c1a8fdd1d4f8525a11901850227808044c4f6a
X-GitHub-Login: pjungkamp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows intel-media-sdk in the ffmpeg transcoding
process spawned by jellyfin to find and load the
`libmfx-gen.so.1.2` from onevpl-intel-gpu if it's included in
`hardware.opengl.extraPackages`.

Adding an overlay with `jellyfin-ffmpeg.override { withVpl = true;
withMfx = false}` should therefore not be required anymore.
---
 pkgs/servers/jellyfin/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/jellyfin/default.nix b/pkgs/servers/jellyfin/default.nix
index b122231c1f28..b4339fbc9a58 100644
--- a/pkgs/servers/jellyfin/default.nix
+++ b/pkgs/servers/jellyfin/default.nix
@@ -29,6 +29,7 @@ buildDotnetModule rec {
   executables = [ "jellyfin" ];
   nugetDeps = ./nuget-deps.nix;
   runtimeDeps = [
+    "/run/opengl-driver"
     ffmpeg
     fontconfig
     freetype

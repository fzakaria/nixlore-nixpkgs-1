From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpv: enable cddaSupport on most platforms
Date: Sun, 25 May 2025 03:33:35 +0000
Message-ID: <410705.patch.9ae229a2f017@nixpkgs.nixlore.dev>
In-Reply-To: <410705@nixpkgs.nixlore.dev>
References: <410705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410705/commits/9ae229a2f017f5345c427db7107cc26d488275fd
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

regarding darwin:
the underlying `libcdio`/`libcdio-paranoia` packages indicate that they
support all the same platforms as mpv, so it's possible we could just
default this to `true`.
however, the nixpkgs commit which added darwin support to `mplayer`
explicitly changed `cddaSupport` from `true` to `!darwin`;
given the similarity of these packages, it's safer to replicate that
behavior for mpv until a darwin user can demonstrate working cdda.
see 85f2c3ebc9608f8efe8dbbccc798fa7550ef45a6
---
 pkgs/applications/video/mpv/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/video/mpv/default.nix b/pkgs/applications/video/mpv/default.nix
index 4edc2c35c49e..b5552f53b332 100644
--- a/pkgs/applications/video/mpv/default.nix
+++ b/pkgs/applications/video/mpv/default.nix
@@ -69,7 +69,7 @@
   bluraySupport ? true,
   bs2bSupport ? true,
   cacaSupport ? true,
-  cddaSupport ? false,
+  cddaSupport ? !stdenv.hostPlatform.isDarwin,
   cmsSupport ? true,
   drmSupport ? stdenv.hostPlatform.isLinux,
   dvbinSupport ? stdenv.hostPlatform.isLinux,

From: "Alois Wohlschlager" <alois1@gmx-topmail.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vlc: disable VDPAU for now
Date: Sat, 22 Mar 2025 13:45:52 +0000
Message-ID: <392101.patch.242694006e7d@nixpkgs.nixlore.dev>
In-Reply-To: <392101@nixpkgs.nixlore.dev>
References: <392101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392101/commits/242694006e7dfdadc91f37567bcfdad762797b87
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is reportedly [1] broken, and I am not able to work out the reason. As
videos playing properly without hardware acceleration is better than videos
not playing at all, disable it for now.

[1] https://github.com/NixOS/nixpkgs/issues/299174
---
 pkgs/by-name/vl/vlc/package.nix | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/pkgs/by-name/vl/vlc/package.nix b/pkgs/by-name/vl/vlc/package.nix
index f6052bcbfaa3..ecd7d85d0064 100644
--- a/pkgs/by-name/vl/vlc/package.nix
+++ b/pkgs/by-name/vl/vlc/package.nix
@@ -61,7 +61,6 @@
   libupnp,
   libv4l,
   libva,
-  libvdpau,
   libvorbis,
   libxml2,
   live555,
@@ -184,7 +183,6 @@ stdenv.mkDerivation (finalAttrs: {
       libupnp
       libv4l
       libva
-      libvdpau
       libvorbis
       libxml2
       lua5
@@ -286,11 +284,6 @@ stdenv.mkDerivation (finalAttrs: {
     sed -i 's|^#define CONFIGURE_LINE.*$|#define CONFIGURE_LINE "<removed>"|g' config.h
   '';
 
-  # fails on high core machines
-  # ld: cannot find -lvlc_vdpau: No such file or directory
-  # https://code.videolan.org/videolan/vlc/-/issues/27338
-  enableParallelInstalling = false;
-
   # Add missing SOFA files
   # Given in EXTRA_DIST, but not in install-data target
   postInstall = ''

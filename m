From: "abmantis" <amfcalt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bumblebee: add xf86inputmouse to x11 modules
Date: Sun, 21 Jan 2024 17:12:14 +0000
Message-ID: <282646.patch.16dfb10f2b56@nixpkgs.nixlore.dev>
In-Reply-To: <282646@nixpkgs.nixlore.dev>
References: <282646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282646/commits/16dfb10f2b56751a70fe4fd190936accb69008df
X-GitHub-Login: abmantis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without this the X11 server would fail to start with the error:

```(EE) Failed to load module "mouse" (module does not exist, 0)```
---
 pkgs/tools/X11/bumblebee/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/X11/bumblebee/default.nix b/pkgs/tools/X11/bumblebee/default.nix
index 0415489bd765..cc53bbac9f4c 100644
--- a/pkgs/tools/X11/bumblebee/default.nix
+++ b/pkgs/tools/X11/bumblebee/default.nix
@@ -18,7 +18,7 @@
 
 { stdenv, lib, fetchurl, fetchpatch, pkg-config, help2man, makeWrapper
 , glib, libbsd
-, libX11, xorgserver, kmod, xf86videonouveau
+, libX11, xorgserver, kmod, xf86videonouveau, xf86inputmouse
 , nvidia_x11, virtualgl, libglvnd
 , automake111x, autoconf
 # The below should only be non-null in a x86_64 system. On a i686
@@ -42,7 +42,7 @@ let
 
   bbdPath = lib.makeBinPath [ kmod xorgserver ];
 
-  xmodules = lib.concatStringsSep "," (map (x: "${x.out or x}/lib/xorg/modules") ([ xorgserver ] ++ lib.optional (!useNvidia) xf86videonouveau));
+  xmodules = lib.concatStringsSep "," (map (x: "${x.out or x}/lib/xorg/modules") ([ xorgserver xf86inputmouse] ++ lib.optional (!useNvidia) xf86videonouveau));
 
   modprobePatch = fetchpatch {
     url = "https://github.com/Bumblebee-Project/Bumblebee/commit/1ada79fe5916961fc4e4917f8c63bb184908d986.patch";

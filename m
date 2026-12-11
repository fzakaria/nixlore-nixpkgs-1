From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] love_0_10: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 20:02:40 +0000
Message-ID: <600992.patch.6bb17ee72ee7@nixpkgs.nixlore.dev>
In-Reply-To: <600992@nixpkgs.nixlore.dev>
References: <600992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600992/commits/6bb17ee72ee7e180ecbdaf7572f47354c9a0f047
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/love_0_10/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/lo/love_0_10/package.nix b/pkgs/by-name/lo/love_0_10/package.nix
index 583f40f3bce5..7b55c8239798 100644
--- a/pkgs/by-name/lo/love_0_10/package.nix
+++ b/pkgs/by-name/lo/love_0_10/package.nix
@@ -35,10 +35,16 @@ stdenv.mkDerivation rec {
     sha256 = "19yfmlcx6w8yi4ndm5lni8lrsvnn77bxw5py0dc293nzzlaqa9ym";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     pkg-config
     autoconf
     automake
+    libtool
+    which
+    SDL2 # AM_PATH_SDL2
   ];
   buildInputs = [
     SDL2
@@ -54,8 +60,6 @@ stdenv.mkDerivation rec {
     libvorbis
     libogg
     libtheora
-    which
-    libtool
   ];
 
   preConfigure = "$shell ./platform/unix/automagic";

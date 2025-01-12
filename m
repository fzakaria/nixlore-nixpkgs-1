From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnome-recipes: fix `gcc-14` build
Date: Sun, 12 Jan 2025 22:06:45 +0000
Message-ID: <373297.patch.44ac0b526313@nixpkgs.nixlore.dev>
In-Reply-To: <373297@nixpkgs.nixlore.dev>
References: <373297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373297/commits/44ac0b526313aa0065760cc527b5514008a4f502
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change the build fails as: https://hydra.nixos.org/build/283869507

    ../src/gr-cooking-view.c: In function 'gr_cooking_view_stop':
    /nix/store/y8fxzs8srzd6d74a85zbpssjr8wkj9q4-glib-2.82.1-dev/include/glib-2.0/glib/gmem.h:143:18: error: passing argument 1 of 'g_array_unref' from incompatible pointer type [-Wincompatible-pointer-types]
      143 |       (destroy) (_ptr);                                  \
          |                  ^~~~
          |                  |
          |                  GPtrArray * {aka struct _GPtrArray *}
    ../src/gr-cooking-view.c:666:9: note: in expansion of macro 'g_clear_pointer'
      666 |         g_clear_pointer (&view->images, g_array_unref);
          |         ^~~~~~~~~~~~~~~
---
 pkgs/by-name/gn/gnome-recipes/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/gn/gnome-recipes/package.nix b/pkgs/by-name/gn/gnome-recipes/package.nix
index c2eac8eb8baa..a3fe050d1dd8 100644
--- a/pkgs/by-name/gn/gnome-recipes/package.nix
+++ b/pkgs/by-name/gn/gnome-recipes/package.nix
@@ -2,6 +2,7 @@
   stdenv,
   lib,
   fetchFromGitLab,
+  fetchpatch,
   meson,
   ninja,
   pkg-config,
@@ -35,6 +36,15 @@ stdenv.mkDerivation rec {
     sha256 = "GyFOwEYmipQdFLtTXn7+NvhDTzxBlOAghr3cZT4QpQw=";
   };
 
+  patches = [
+    # gcc-14 build failure fix
+    (fetchpatch {
+      name = "gcc-14.patch";
+      url = "https://gitlab.gnome.org/GNOME/recipes/-/commit/c0304675f63a33737b24fdf37e06c6b154a91a31.patch";
+      hash = "sha256-YTf4NDwUiU/q96RAXKTO499pW9sPrgh8IvdPBPEnV6Q=";
+    })
+  ];
+
   nativeBuildInputs = [
     meson
     ninja

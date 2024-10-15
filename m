From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gobject-introspection: fix build
Date: Tue, 15 Oct 2024 20:07:14 +0000
Message-ID: <348872.patch.3d00ba82a8f8@nixpkgs.nixlore.dev>
In-Reply-To: <348872@nixpkgs.nixlore.dev>
References: <348872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348872/commits/3d00ba82a8f8622616eabe68fdd3075ef0ef4c68
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gobject-introspection/default.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/development/libraries/gobject-introspection/default.nix b/pkgs/development/libraries/gobject-introspection/default.nix
index 2d8f7104a0a0..43fdc034eecd 100644
--- a/pkgs/development/libraries/gobject-introspection/default.nix
+++ b/pkgs/development/libraries/gobject-introspection/default.nix
@@ -61,11 +61,6 @@ stdenv.mkDerivation (finalAttrs: {
       src = ./absolute_shlib_path.patch;
       inherit nixStoreDir;
     })
-    (fetchpatch2 {
-      name = "setuptools-74.0-compat.patch";
-      url = "https://github.com/GNOME/gobject-introspection/commit/a2139dba59eac283a7f543ed737f038deebddc19.patch";
-      hash = "sha256-n++wpQuJhAEYtcu8LZDC4+Tx1MYuFIMysFgrvz68jWU=";
-    })
   ] ++ lib.optionals x11Support [
     # Hardcode the cairo shared library path in the Cairo gir shipped with this package.
     # https://github.com/NixOS/nixpkgs/issues/34080

From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnome2.gtksourceview: fix build with gcc-14
Date: Fri, 27 Dec 2024 18:28:44 +0000
Message-ID: <368606.patch.1d713d772f68@nixpkgs.nixlore.dev>
In-Reply-To: <368606@nixpkgs.nixlore.dev>
References: <368606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368606/commits/1d713d772f6858d1fb620fd25a3bb0f4a8fd7596
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/gnome-2/desktop/gtksourceview/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/desktops/gnome-2/desktop/gtksourceview/default.nix b/pkgs/desktops/gnome-2/desktop/gtksourceview/default.nix
index 95455d76db79..30a33349e5a2 100644
--- a/pkgs/desktops/gnome-2/desktop/gtksourceview/default.nix
+++ b/pkgs/desktops/gnome-2/desktop/gtksourceview/default.nix
@@ -45,6 +45,9 @@ stdenv.mkDerivation (finalAttrs: {
     })
   ];
 
+  # Fix build with gcc 14
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=incompatible-pointer-types";
+
   nativeBuildInputs = [
     pkg-config
     intltool

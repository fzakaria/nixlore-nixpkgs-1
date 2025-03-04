From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnome-commander: 1.18.1-unstable-2024-10-18 -> 1.18.2
Date: Tue, 04 Mar 2025 09:39:15 +0000
Message-ID: <386966.patch.2c636ad0caff@nixpkgs.nixlore.dev>
In-Reply-To: <386966@nixpkgs.nixlore.dev>
References: <386966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386966/commits/2c636ad0caffc5faba2d2d16791b34229b26ed76
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have to apologize to users, that I miscalculated their trend towards
adopting Rust and GTK4. They are not releasing a new version based on
the main branch, but the GTK3 one, so I decided to align with upstream
to switch back to GTK3 here.
---
 pkgs/by-name/gn/gnome-commander/package.nix | 21 +++++----------------
 1 file changed, 5 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/gn/gnome-commander/package.nix b/pkgs/by-name/gn/gnome-commander/package.nix
index 4504abf84c3b..5b03c4178e94 100644
--- a/pkgs/by-name/gn/gnome-commander/package.nix
+++ b/pkgs/by-name/gn/gnome-commander/package.nix
@@ -7,10 +7,7 @@
   pkg-config,
   flex,
   itstool,
-  rustPlatform,
-  rustc,
-  cargo,
-  wrapGAppsHook4,
+  wrapGAppsHook3,
   desktop-file-utils,
   exiv2,
   libgsf,
@@ -22,14 +19,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gnome-commander";
-  version = "1.18.1-unstable-2024-10-18";
+  version = "1.18.2";
 
   src = fetchFromGitLab {
     domain = "gitlab.gnome.org";
     owner = "GNOME";
     repo = "gnome-commander";
-    rev = "28dadb1ef9342bb1a5f9a65b1a5bf3bd80e3d30a";
-    hash = "sha256-DxsZJht+PD3vY5vc1vzpRD8FHBPKcjK4qfke5nhvHS0=";
+    tag = finalAttrs.version;
+    hash = "sha256-dNZDlpvpN5hh/3YccZPJDEFkBLv9I8YOdFT/COp7+Uw=";
   };
 
   # hard-coded schema paths
@@ -40,21 +37,13 @@ stdenv.mkDerivation (finalAttrs: {
         '/share/gsettings-schemas/${finalAttrs.finalPackage.name}/glib-2.0/schemas'
   '';
 
-  cargoDeps = rustPlatform.fetchCargoVendor {
-    inherit (finalAttrs) pname version src;
-    hash = "sha256-dOd/4n8G/zEsF0ClqhI2QBLosEz3uyzC9q5sHDVWAx4=";
-  };
-
   nativeBuildInputs = [
     meson
     ninja
     pkg-config
     flex
     itstool
-    rustPlatform.cargoSetupHook
-    rustc
-    cargo
-    wrapGAppsHook4
+    wrapGAppsHook3
     desktop-file-utils
   ];
 

From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] flatpak: fix cross
Date: Wed, 12 Feb 2025 19:57:56 +0000
Message-ID: <381532.patch.38ed6ea8d38f@nixpkgs.nixlore.dev>
In-Reply-To: <381532@nixpkgs.nixlore.dev>
References: <381532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381532/commits/38ed6ea8d38fecd57f6501859c2129b7d4be8a92
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flatpak/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fl/flatpak/package.nix b/pkgs/by-name/fl/flatpak/package.nix
index 339c9337aa31..2c7f35e98324 100644
--- a/pkgs/by-name/fl/flatpak/package.nix
+++ b/pkgs/by-name/fl/flatpak/package.nix
@@ -139,6 +139,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   strictDeps = true;
 
+  depsBuildBuild = [ pkg-config ];
+
   nativeBuildInputs =
     [
       (python3.pythonOnBuildForHost.withPackages (p: [ p.pyparsing ]))
@@ -148,6 +150,7 @@ stdenv.mkDerivation (finalAttrs: {
       ninja
       pkg-config
       validatePkgConfig
+      wayland-scanner
       wrapGAppsNoGuiHook
     ]
     ++ lib.optional withGtkDoc gtk-doc
@@ -180,7 +183,6 @@ stdenv.mkDerivation (finalAttrs: {
       python3
       wayland
       wayland-protocols
-      wayland-scanner
       xorg.libXau
       zstd
     ]

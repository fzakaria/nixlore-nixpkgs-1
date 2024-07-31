From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gruvbox-gtk-theme: drop dependency on gnome-shell, mutter and many more
Date: Wed, 31 Jul 2024 23:02:20 +0000
Message-ID: <331392.patch.2638e899c07e@nixpkgs.nixlore.dev>
In-Reply-To: <331392@nixpkgs.nixlore.dev>
References: <331392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331392/commits/2638e899c07ebe8e41dea7960e2704d3419d0cc1
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The makefile just defaults to the newest gnome version when it can't
find gnome-shell which is probably good enough for us.
---
 pkgs/by-name/gr/gruvbox-gtk-theme/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/gr/gruvbox-gtk-theme/package.nix b/pkgs/by-name/gr/gruvbox-gtk-theme/package.nix
index 2b43ec63d358..f567da088067 100644
--- a/pkgs/by-name/gr/gruvbox-gtk-theme/package.nix
+++ b/pkgs/by-name/gr/gruvbox-gtk-theme/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenvNoCC,
   fetchFromGitHub,
-  gnome,
   sassc,
   gnome-themes-extra,
   gtk-engine-murrine,
@@ -32,7 +31,7 @@ stdenvNoCC.mkDerivation {
 
   propagatedUserEnvPkgs = [ gtk-engine-murrine ];
 
-  nativeBuildInputs = [ gnome.gnome-shell sassc ];
+  nativeBuildInputs = [ sassc ];
   buildInputs = [ gnome-themes-extra ];
 
   dontBuild = true;

From: =?utf-8?q?Marcell_T=C3=B3th?= <elfenermarcell@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] free42: fix import/export menus by switching from gtk3 to wrapGAppsHook3 (#377260)
Date: Tue, 28 Jan 2025 10:06:38 +0000
Message-ID: <377520.patch.96f4f2b988ad@nixpkgs.nixlore.dev>
In-Reply-To: <377520@nixpkgs.nixlore.dev>
References: <377520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377520/commits/96f4f2b988ad70bac76e07bb5b6b67b511eb3dc5
X-GitHub-Login: elfenermarcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/free42/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fr/free42/package.nix b/pkgs/by-name/fr/free42/package.nix
index ee1be3804755..b51861886c61 100644
--- a/pkgs/by-name/fr/free42/package.nix
+++ b/pkgs/by-name/fr/free42/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   alsa-lib,
   copyDesktopItems,
-  gtk3,
+  wrapGAppsHook3,
   makeDesktopItem,
   pkg-config,
 }:
@@ -23,11 +23,11 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     copyDesktopItems
     pkg-config
+    wrapGAppsHook3
   ];
 
   buildInputs = [
     alsa-lib
-    gtk3
   ];
 
   postPatch = ''

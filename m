From: "Tom van Dijk" <18gatenmaker6@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] vintagestory: remove unused deps
Date: Wed, 25 Jun 2025 18:49:57 +0000
Message-ID: <420002.patch.3649c2512d12@nixpkgs.nixlore.dev>
In-Reply-To: <420002@nixpkgs.nixlore.dev>
References: <420002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420002/commits/3649c2512d12df7898ca04783fea02d7e52f2ca0
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Used ltrace and LD_DEBUG=libs to deduce which libraries weren't loaded
from the nix store and thus already vendored. This saves ~400 MiB in
closure size.
---
 pkgs/by-name/vi/vintagestory/package.nix | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/pkgs/by-name/vi/vintagestory/package.nix b/pkgs/by-name/vi/vintagestory/package.nix
index e61c61e264df..b075b9b23dc2 100644
--- a/pkgs/by-name/vi/vintagestory/package.nix
+++ b/pkgs/by-name/vi/vintagestory/package.nix
@@ -5,12 +5,8 @@
   makeWrapper,
   makeDesktopItem,
   copyDesktopItems,
-  sqlite,
-  openal,
   cairo,
   libGLU,
-  SDL2,
-  freealut,
   libglvnd,
   pipewire,
   libpulseaudio,
@@ -112,12 +108,8 @@ stdenv.mkDerivation (finalAttrs: {
   passthru = {
     updateScript = ./update.sh;
     runtimeLibs = [
-      sqlite
-      openal
       cairo
       libGLU
-      SDL2
-      freealut
       libglvnd
       pipewire
       libpulseaudio

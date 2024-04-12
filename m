From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] element-desktop: fix screen sharing on wayland
Date: Fri, 12 Apr 2024 22:15:43 +0000
Message-ID: <303725.patch.3a083ae7e2b1@nixpkgs.nixlore.dev>
In-Reply-To: <303725@nixpkgs.nixlore.dev>
References: <303725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303725/commits/3a083ae7e2b12229f9dd0a3c7b56fcc7d0a4cf5b
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without this change, starting a screen share on wayland (sway) only showed
a black screen
---
 .../networking/instant-messengers/element/element-desktop.nix   | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/networking/instant-messengers/element/element-desktop.nix b/pkgs/applications/networking/instant-messengers/element/element-desktop.nix
index ffbee0f25f82..55fc226aab1c 100644
--- a/pkgs/applications/networking/instant-messengers/element/element-desktop.nix
+++ b/pkgs/applications/networking/instant-messengers/element/element-desktop.nix
@@ -17,6 +17,7 @@
 , CoreServices
 , desktopToDarwinBundle
 , libnotify
+, pipewire
 , useKeytar ? true
 }:
 
@@ -82,6 +83,7 @@ stdenv.mkDerivation (finalAttrs: builtins.removeAttrs pinData [ "hashes" ] // {
     let
       libPath = lib.makeLibraryPath [
         libnotify
+        pipewire
       ];
     in
   ''

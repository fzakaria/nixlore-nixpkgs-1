From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/40] mgba: depend on elfutils instead of unmaintained libelf
Date: Sat, 02 Dec 2023 01:51:54 +0000
Message-ID: <271568.patch.8dc67cb3305a@nixpkgs.nixlore.dev>
In-Reply-To: <271568@nixpkgs.nixlore.dev>
References: <271568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271568/commits/8dc67cb3305a12587545ae86493b88b426f5b2ec
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

    See nixos/nixpkgs#271473.

    I added `zstd` based on reading the build log, which said that the
    detection for the [USE_ELF](https://github.com/mgba-emu/mgba/blob/master/CMakeLists.txt#L523)
    feature wasn't triggering because `elfutils` needed `libzstd`.
---
 pkgs/applications/emulators/mgba/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/emulators/mgba/default.nix b/pkgs/applications/emulators/mgba/default.nix
index a52ee7ca30ce..cf5f87e21378 100644
--- a/pkgs/applications/emulators/mgba/default.nix
+++ b/pkgs/applications/emulators/mgba/default.nix
@@ -1,18 +1,19 @@
 { lib
 , stdenv
-, fetchFromGitHub
 , SDL2
 , cmake
+, elfutils
+, fetchFromGitHub
 , ffmpeg
 , libedit
-, libelf
 , libepoxy
+, libsForQt5
 , libzip
 , lua5_4
 , minizip
 , pkg-config
-, libsForQt5
 , wrapGAppsHook
+, zstd
 }:
 
 let
@@ -48,9 +49,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     SDL2
+    elfutils
     ffmpeg
     libedit
-    libelf
     libepoxy
     libzip
     lua
@@ -58,6 +59,7 @@ stdenv.mkDerivation (finalAttrs: {
     qtbase
     qtmultimedia
     qttools
+    zstd
   ];
 
   meta = with lib; {

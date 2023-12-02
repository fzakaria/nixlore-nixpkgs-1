From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/40] lv2lint: don't depend on libelf
Date: Sat, 02 Dec 2023 01:51:53 +0000
Message-ID: <271568.patch.a18b7eec90aa@nixpkgs.nixlore.dev>
In-Reply-To: <271568@nixpkgs.nixlore.dev>
References: <271568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271568/commits/a18b7eec90aaf6d657dea30e789d91a59a64204a
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package is only needed if the optional elf-tests feature is turned on, and we don't do that.

See [README.md](https://git.open-music-kontrollers.ch/~hp/lv2lint/tree/master/item/README.md#compile-options).
---
 pkgs/applications/audio/lv2lint/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/lv2lint/default.nix b/pkgs/applications/audio/lv2lint/default.nix
index e643343d8b4a..f55a0a4ccb84 100644
--- a/pkgs/applications/audio/lv2lint/default.nix
+++ b/pkgs/applications/audio/lv2lint/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, fetchurl, pkg-config, meson, ninja, lv2, lilv, curl, libelf }:
+{ stdenv, lib, fetchurl, pkg-config, meson, ninja, lv2, lilv, curl }:
 
 stdenv.mkDerivation rec {
   pname = "lv2lint";
@@ -10,7 +10,7 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [ pkg-config meson ninja ];
-  buildInputs = [ lv2 lilv curl libelf ];
+  buildInputs = [ lv2 lilv curl ];
 
   meta = with lib; {
     description = "Check whether a given LV2 plugin is up to the specification";

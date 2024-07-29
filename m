From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "bazarr: use libarchive instead of unar"
Date: Mon, 29 Jul 2024 07:07:58 +0000
Message-ID: <330800.patch.8109e721b7bc@nixpkgs.nixlore.dev>
In-Reply-To: <330800@nixpkgs.nixlore.dev>
References: <330800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330800/commits/8109e721b7bc803009477ec38dff3e57d4090c52
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 0481587e3594e99ce4a47cb183a3c8f427a0afd5.

There's a bunch more places that just hardcode unar anyway,
and unar builds now...
---
 pkgs/servers/bazarr/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/bazarr/default.nix b/pkgs/servers/bazarr/default.nix
index daa8f55e87cb..e30beee899ef 100644
--- a/pkgs/servers/bazarr/default.nix
+++ b/pkgs/servers/bazarr/default.nix
@@ -1,9 +1,9 @@
-{ stdenv, lib, fetchurl, makeWrapper, unzip, python3, libarchive, ffmpeg, nixosTests }:
+{ stdenv, lib, fetchurl, makeWrapper, unzip, python3, unar, ffmpeg, nixosTests }:
 
 let
   runtimeProgDeps = [
     ffmpeg
-    libarchive
+    unar
   ];
 in
 stdenv.mkDerivation rec {

From: "Adam Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] distrobuilder: add repack-windows dependencies
Date: Tue, 17 Sep 2024 19:19:53 +0000
Message-ID: <342611.patch.9e93e4b8956b@nixpkgs.nixlore.dev>
In-Reply-To: <342611@nixpkgs.nixlore.dev>
References: <342611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342611/commits/9e93e4b8956b7a10b6b583deab234ceb423f32d5
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

repack-windows is used to inject Incus device drivers into a Windows ISO for use with Incus.
---
 .../virtualization/distrobuilder/default.nix  | 20 ++++++++++++-------
 1 file changed, 13 insertions(+), 7 deletions(-)

diff --git a/pkgs/tools/virtualization/distrobuilder/default.nix b/pkgs/tools/virtualization/distrobuilder/default.nix
index 5ccf8070c3c9..ed53623e5454 100644
--- a/pkgs/tools/virtualization/distrobuilder/default.nix
+++ b/pkgs/tools/virtualization/distrobuilder/default.nix
@@ -1,24 +1,30 @@
 { lib
-, pkg-config
 , buildGoModule
-, fetchFromGitHub
-, makeWrapper
+, callPackage
+, cdrkit
 , coreutils
+, debootstrap
+, fetchFromGitHub
 , gnupg
 , gnutar
-, squashfsTools
-, debootstrap
-, callPackage
+, hivex
+, makeWrapper
 , nixosTests
+, pkg-config
+, squashfsTools
+, wimlib
 }:
 
 let
   bins = [
+    cdrkit
     coreutils
+    debootstrap
     gnupg
     gnutar
+    hivex
     squashfsTools
-    debootstrap
+    wimlib
   ];
 in
 buildGoModule rec {

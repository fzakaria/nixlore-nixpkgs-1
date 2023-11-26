From: =?utf-8?q?Stian_L=C3=A5gstad?= <stianlagstad@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] igv: Fix missing wrapGAppsHook causing causing GLib-GIO-ERROR
Date: Sun, 26 Nov 2023 18:59:40 +0000
Message-ID: <270229.patch.54f913f86286@nixpkgs.nixlore.dev>
In-Reply-To: <270229@nixpkgs.nixlore.dev>
References: <270229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270229/commits/54f913f862861c099f56678cec3fdc0e080b4ead
X-GitHub-Login: stianlagstad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes https://github.com/NixOS/nixpkgs/issues/270226
---
 pkgs/applications/science/biology/igv/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/science/biology/igv/default.nix b/pkgs/applications/science/biology/igv/default.nix
index 52d388ab023d..a74208c706a1 100644
--- a/pkgs/applications/science/biology/igv/default.nix
+++ b/pkgs/applications/science/biology/igv/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchzip, jdk11 }:
+{ lib, stdenv, fetchzip, jdk11, wrapGAppsHook }:
 
 stdenv.mkDerivation rec {
   pname = "igv";
@@ -24,6 +24,7 @@ stdenv.mkDerivation rec {
     chmod +x $out/bin/igv
     chmod +x $out/bin/igvtools
   '';
+  nativeBuildInputs = [ wrapGAppsHook ];
 
   meta = with lib; {
     homepage = "https://www.broadinstitute.org/igv/";

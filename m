From: "Cobalt" <cobalt@cobalt.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] chore: Adopt new upstream
Date: Tue, 20 Feb 2024 12:30:03 +0000
Message-ID: <290187.patch.fb0a8315927f@nixpkgs.nixlore.dev>
In-Reply-To: <290187@nixpkgs.nixlore.dev>
References: <290187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290187/commits/fb0a8315927fe87d04b8b378edcd9fb8bc17a50c
X-GitHub-Login: Chaostheorie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adops new upstream and adds support for the autotools based build.
---
 pkgs/tools/misc/byobu/default.nix | 26 ++++++++++++--------------
 1 file changed, 12 insertions(+), 14 deletions(-)

diff --git a/pkgs/tools/misc/byobu/default.nix b/pkgs/tools/misc/byobu/default.nix
index efcf679c1994..4fddbe4979ae 100644
--- a/pkgs/tools/misc/byobu/default.nix
+++ b/pkgs/tools/misc/byobu/default.nix
@@ -1,23 +1,21 @@
-{ lib, stdenv, fetchurl, makeWrapper
-, python3, perl, textual-window-manager
-, gettext, vim, bc, screen }:
-
-let
-  pythonEnv = python3.withPackages (ps: with ps; [ snack ]);
-in
-stdenv.mkDerivation rec {
-  version = "5.133";
+{ lib, stdenv, fetchFromGitHub, makeWrapper, python3, perl
+, textual-window-manager, gettext, vim, autoreconfHook, bc, screen }:
+let pythonEnv = python3.withPackages (ps: with ps; [ snack ]);
+in stdenv.mkDerivation rec {
+  version = "6.12";
   pname = "byobu";
 
-  src = fetchurl {
-    url = "https://launchpad.net/byobu/trunk/${version}/+download/byobu_${version}.orig.tar.gz";
-    sha256 = "0qvmmdnvwqbgbhn5c8asmrmjhclcl029py2d2zvmd7h5ij7s93jd";
+  src = fetchFromGitHub {
+    owner = "dustinkirkland";
+    repo = pname;
+    rev = version;
+    hash = "sha256-NzC9Njsnz14mfKnERGDZw8O3vux0wnfCKwjUeTBQswc=";
   };
 
   doCheck = true;
 
   strictdeps = true;
-  nativeBuildInputs = [ makeWrapper gettext ];
+  nativeBuildInputs = [ makeWrapper gettext autoreconfHook ];
   buildInputs = [ perl ]; # perl is needed for `lib/byobu/include/*` scripts
   propagatedBuildInputs = [ textual-window-manager screen ];
 
@@ -39,7 +37,7 @@ stdenv.mkDerivation rec {
     done
 
     # Override the symlinks otherwise they mess with the wrapping
-    cp --remove-destination $out/bin/byobu $out/bin/byobu-screen
+    cp --remove-destination $out/bin/byobu $out/bin/byobu-screen                   
     cp --remove-destination $out/bin/byobu $out/bin/byobu-tmux
 
     for i in $out/bin/byobu*; do

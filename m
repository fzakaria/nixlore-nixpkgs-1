From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] emacs: handle preUnpack and postUnpack correctly for melpaBuild
Date: Fri, 19 Jul 2024 14:46:32 +0000
Message-ID: <328453.patch.1476e32c1df3@nixpkgs.nixlore.dev>
In-Reply-To: <328453@nixpkgs.nixlore.dev>
References: <328453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328453/commits/1476e32c1df303c51d427767007f85c7ff8bded3
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without this patch, if there are preUnpack or postUnpack in the
arguments of melpaBuild, they will override the value set by
melpaBuild.  With this patch applied, the argument and the value set
by melpaBuild are merged instead.
---
 pkgs/applications/editors/emacs/build-support/melpa.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/emacs/build-support/melpa.nix b/pkgs/applications/editors/emacs/build-support/melpa.nix
index 685402d4adbc..6249f4e7f186 100644
--- a/pkgs/applications/editors/emacs/build-support/melpa.nix
+++ b/pkgs/applications/editors/emacs/build-support/melpa.nix
@@ -4,7 +4,7 @@
 { lib, stdenv, fetchFromGitHub, emacs, texinfo, writeText, gcc }:
 
 let
-  handledArgs = [ "meta" ];
+  handledArgs = [ "meta" "preUnpack" "postUnpack" ];
   genericBuild = import ./generic.nix { inherit lib stdenv emacs texinfo writeText gcc; };
 
   packageBuild = stdenv.mkDerivation {
@@ -66,6 +66,8 @@ in
     (${ename} :fetcher git :url ""
               ${lib.optionalString (files != null) ":files ${files}"})
   '')
+, preUnpack ? ""
+, postUnpack ? ""
 , meta ? {}
 , ...
 }@args:
@@ -99,12 +101,12 @@ genericBuild ({
     ln -s "$packageBuild" "$NIX_BUILD_TOP/package-build"
 
     mkdir -p "$NIX_BUILD_TOP/packages"
-  '';
+  '' + preUnpack;
 
   postUnpack = ''
     mkdir -p "$NIX_BUILD_TOP/working"
     ln -s "$NIX_BUILD_TOP/$sourceRoot" "$NIX_BUILD_TOP/working/$ename"
-  '';
+  '' + postUnpack;
 
   buildPhase = ''
     runHook preBuild

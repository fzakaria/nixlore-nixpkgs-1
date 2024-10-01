From: "Michael Adler" <therisen06@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-fixup: format, add updateScript
Date: Tue, 01 Oct 2024 08:18:26 +0000
Message-ID: <345667.patch.c3058c28f282@nixpkgs.nixlore.dev>
In-Reply-To: <345667@nixpkgs.nixlore.dev>
References: <345667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345667/commits/c3058c28f2824877cdd352852e9f162cd05b5ef6
X-GitHub-Login: michaeladler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-fixup/package.nix | 23 +++++++++++++++++++++--
 1 file changed, 21 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gi/git-fixup/package.nix b/pkgs/by-name/gi/git-fixup/package.nix
index 9a42a529e726..467870e33f32 100644
--- a/pkgs/by-name/gi/git-fixup/package.nix
+++ b/pkgs/by-name/gi/git-fixup/package.nix
@@ -1,4 +1,14 @@
-{ lib, stdenvNoCC, fetchFromGitHub, makeWrapper, git, coreutils, gnused, gnugrep }:
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  makeWrapper,
+  git,
+  coreutils,
+  gnused,
+  gnugrep,
+  nix-update-script,
+}:
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "git-fixup";
@@ -28,9 +38,18 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   postInstall = ''
     wrapProgram $out/bin/git-fixup \
-      --prefix PATH : "${lib.makeBinPath [ git coreutils gnused gnugrep ]}"
+      --prefix PATH : "${
+        lib.makeBinPath [
+          git
+          coreutils
+          gnused
+          gnugrep
+        ]
+      }"
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Fighting the copy-paste element of your rebase workflow";
     homepage = "https://github.com/keis/git-fixup";

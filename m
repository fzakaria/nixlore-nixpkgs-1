From: "Vincent Fischer" <fischervincent98@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 003/100] prism-model-checker: use gcc 13
Date: Thu, 10 Jul 2025 16:47:19 +0000
Message-ID: <424100.patch.cc05b7ff15cc@nixpkgs.nixlore.dev>
In-Reply-To: <424100@nixpkgs.nixlore.dev>
References: <424100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424100/commits/cc05b7ff15ccb0a5b1f34fccfb8b59f70bedb313
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build fails with newer versions.
---
 pkgs/by-name/pr/prism-model-checker/package.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/prism-model-checker/package.nix b/pkgs/by-name/pr/prism-model-checker/package.nix
index ffab24608469..80575f375bb2 100644
--- a/pkgs/by-name/pr/prism-model-checker/package.nix
+++ b/pkgs/by-name/pr/prism-model-checker/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
-  stdenv,
-  gccStdenv,
+  #  stdenv,
+  gcc13Stdenv,
   coreutils,
   fetchFromGitHub,
   openjdk,
@@ -11,8 +11,14 @@
   makeDesktopItem,
   makeWrapper,
 }:
+
 let
-  stdenv' = if stdenv.hostPlatform.isDarwin then gccStdenv else stdenv;
+  # The current version of prism does not build with gcc > 13
+  # it should be fixed in the upcoming version of prism.
+  # at that point revert stdenv' to :
+  #
+  # stdenv' = if stdenv.hostPlatform.isDarwin then gccStdenv else stdenv;
+  stdenv' = gcc13Stdenv;
 in
 stdenv'.mkDerivation (finalAttrs: {
   pname = "prism-model-checker";

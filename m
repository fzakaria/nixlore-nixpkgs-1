From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chruby-fish: 0.8.2 -> 1.0.0
Date: Fri, 18 Apr 2025 17:54:03 +0000
Message-ID: <399806.patch.850188005a39@nixpkgs.nixlore.dev>
In-Reply-To: <399806@nixpkgs.nixlore.dev>
References: <399806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399806/commits/850188005a3973593856babf7c023861fa898853
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/JeanMertz/chruby-fish/compare/v0.8.2...v1.0.0
---
 pkgs/by-name/ch/chruby-fish/package.nix | 18 ++++++------------
 1 file changed, 6 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/ch/chruby-fish/package.nix b/pkgs/by-name/ch/chruby-fish/package.nix
index 620a63c1fa52..6535c250477c 100644
--- a/pkgs/by-name/ch/chruby-fish/package.nix
+++ b/pkgs/by-name/ch/chruby-fish/package.nix
@@ -1,26 +1,20 @@
 {
-  stdenv,
   lib,
+  stdenv,
   fetchFromGitHub,
-  chruby,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "chruby-fish";
-  version = "0.8.2";
+  version = "1.0.0";
 
   src = fetchFromGitHub {
     owner = "JeanMertz";
     repo = "chruby-fish";
-    rev = "v${version}";
-    sha256 = "15q0ywsn9pcypbpvlq0wb41x4igxm9bsvhg9a05dqw1n437qjhyb";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Lk6XvmKgEjXVjO3jMjJkCxoX7TGMxq3ib0Ohh/J4IPI=";
   };
 
-  postInstall = ''
-    sed -i -e '1iset CHRUBY_ROOT ${chruby}' $out/share/chruby/auto.fish
-    sed -i -e '1iset CHRUBY_ROOT ${chruby}' $out/share/chruby/chruby.fish
-  '';
-
   installFlags = [ "PREFIX=$(out)" ];
 
   meta = {
@@ -30,4 +24,4 @@ stdenv.mkDerivation rec {
     platforms = lib.platforms.all;
     maintainers = [ lib.maintainers.cohei ];
   };
-}
+})

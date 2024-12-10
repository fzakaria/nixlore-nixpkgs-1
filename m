From: "Tomodachi94" <tomodachi94@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] zsh-you-should-use: modernize
Date: Tue, 10 Dec 2024 08:36:12 +0000
Message-ID: <363849.patch.eb6ea54db50b@nixpkgs.nixlore.dev>
In-Reply-To: <363849@nixpkgs.nixlore.dev>
References: <363849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363849/commits/eb6ea54db50b5f381779c6edb806e251b1768aa6
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zs/zsh-you-should-use/package.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/zs/zsh-you-should-use/package.nix b/pkgs/by-name/zs/zsh-you-should-use/package.nix
index 0746754ecfef..b76c2ba06fb4 100644
--- a/pkgs/by-name/zs/zsh-you-should-use/package.nix
+++ b/pkgs/by-name/zs/zsh-you-should-use/package.nix
@@ -1,14 +1,14 @@
-{ lib, stdenv, fetchFromGitHub }:
+{ lib, stdenvNoCC, fetchFromGitHub }:
 
-stdenv.mkDerivation rec {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "zsh-you-should-use";
   version = "1.9.0";
 
   src = fetchFromGitHub {
     owner = "MichaelAquilina";
-    repo = pname;
-    rev = version;
-    sha256 = "sha256-+3iAmWXSsc4OhFZqAMTwOL7AAHBp5ZtGGtvqCnEOYc0=";
+    repo = "zsh-you-should-use";
+    tag = finalAttrs.version;
+    hash = "sha256-+3iAmWXSsc4OhFZqAMTwOL7AAHBp5ZtGGtvqCnEOYc0=";
   };
 
   strictDeps = true;
@@ -18,10 +18,10 @@ stdenv.mkDerivation rec {
     install -D you-should-use.plugin.zsh $out/share/zsh/plugins/you-should-use/you-should-use.plugin.zsh
   '';
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/MichaelAquilina/zsh-you-should-use";
-    license = licenses.gpl3;
+    license = lib.licenses.gpl3;
     description = "ZSH plugin that reminds you to use existing aliases for commands you just typed";
     maintainers = [ ];
   };
-}
+})

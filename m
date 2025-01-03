From: "Cameo007" <Cameo007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 086/100] [Backport release-24.11] keypunch: 4.0 -> 5.0 (#368286)
Date: Fri, 03 Jan 2025 13:49:55 +0000
Message-ID: <370606.patch.2ef6cb75ba14@nixpkgs.nixlore.dev>
In-Reply-To: <370606@nixpkgs.nixlore.dev>
References: <370606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370606/commits/2ef6cb75ba14df45c688ecb343eadabdb0c88cf2
X-GitHub-Login: Cameo007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

keypunch: 4.0 -> 5.0

Changelog: https://github.com/bragefuglseth/keypunch/releases/tag/v5.0
Diff: https://github.com/bragefuglseth/keypunch/compare/v4.0...v5.0
(cherry picked from commit 0bc5b5d1bb374b73e9fd133c6f0adc5cc95430c3)

Co-authored-by: seth <getchoo@tuta.io>
---
 pkgs/by-name/ke/keypunch/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ke/keypunch/package.nix b/pkgs/by-name/ke/keypunch/package.nix
index 2efc9afb44ce..a9c91fc3d1c5 100644
--- a/pkgs/by-name/ke/keypunch/package.nix
+++ b/pkgs/by-name/ke/keypunch/package.nix
@@ -19,18 +19,18 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "keypunch";
-  version = "4.0";
+  version = "5.0";
 
   src = fetchFromGitHub {
     owner = "bragefuglseth";
     repo = "keypunch";
-    rev = "refs/tags/v${finalAttrs.version}";
-    hash = "sha256-Xd4fzreComOUnoJ6l2ncMWn6DlUeRCM+YwApilhFd/8=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-oP/rbtX72Ng4GVsXl5s8eESrUlJiJ/n05KArZHVo00c=";
   };
 
   cargoDeps = rustPlatform.fetchCargoTarball {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-agFOxSZBi8f0zEPd+ha5c3IAbSH2jHfUx2iNeHFs9jI=";
+    hash = "sha256-Uz9YbD4k3o3WOXCoIW41eUdi+HIfZLZJNszr9y3qezI=";
   };
 
   strictDeps = true;

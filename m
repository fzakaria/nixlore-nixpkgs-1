From: "ghpzin" <ghpzin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gllvm: 1.3.1 -> 1.3.1-unstable-2024-04-28, fix build
Date: Thu, 12 Sep 2024 08:03:44 +0000
Message-ID: <341337.patch.cefa2035dd7d@nixpkgs.nixlore.dev>
In-Reply-To: <341337@nixpkgs.nixlore.dev>
References: <341337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341337/commits/cefa2035dd7d26ee1016f6c3b90fb97209bf6f5e
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/SRI-CSL/gllvm/compare/v1.3.1...154531bdd9c05cd9d01742bc1b35bdf200a487d3

New version has commit disabling failing test, that makes build fail:
https://github.com/SRI-CSL/gllvm/commit/3e87c816bc96898c604a3d2517fdba54202e5170
---
 pkgs/development/tools/gllvm/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/gllvm/default.nix b/pkgs/development/tools/gllvm/default.nix
index 3b754db80fd8..b1350fba7c4e 100644
--- a/pkgs/development/tools/gllvm/default.nix
+++ b/pkgs/development/tools/gllvm/default.nix
@@ -1,14 +1,14 @@
 { lib, buildGoModule, fetchFromGitHub, llvmPackages, getconf }:
 
-buildGoModule rec {
+buildGoModule {
   pname = "gllvm";
-  version = "1.3.1";
+  version = "1.3.1-unstable-2024-04-28";
 
   src = fetchFromGitHub {
     owner = "SRI-CSL";
     repo = "gllvm";
-    rev = "v${version}";
-    sha256 = "sha256-CoreqnMRuPuv+Ci1uyF3HJCJFwK2jwB79okynv6AHTA=";
+    rev = "154531bdd9c05cd9d01742bc1b35bdf200a487d3";
+    sha256 = "sha256-dxrtJFqEEDKx33+sOm+R7huBwbovlKzL4qFXoco8A4s=";
   };
 
   vendorHash = null;

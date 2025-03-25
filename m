From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] linuxPackages.zenpower: Switch to renamed upstream
Date: Tue, 25 Mar 2025 20:36:10 +0000
Message-ID: <393199.patch.6b076e9c2628@nixpkgs.nixlore.dev>
In-Reply-To: <393199@nixpkgs.nixlore.dev>
References: <393199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393199/commits/6b076e9c2628775e64105829cd1c3368cba62546
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same hash and output
---
 pkgs/os-specific/linux/zenpower/default.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/os-specific/linux/zenpower/default.nix b/pkgs/os-specific/linux/zenpower/default.nix
index 019734b0a8eb..803e1daafa96 100644
--- a/pkgs/os-specific/linux/zenpower/default.nix
+++ b/pkgs/os-specific/linux/zenpower/default.nix
@@ -2,17 +2,15 @@
   lib,
   stdenv,
   kernel,
-  fetchFromGitea,
+  fetchgit,
 }:
 
 stdenv.mkDerivation rec {
   pname = "zenpower";
   version = "unstable-2022-11-04";
 
-  src = fetchFromGitea {
-    domain = "git.exozy.me";
-    owner = "a";
-    repo = "zenpower3";
+  src = fetchgit {
+    url = "https://git.unnamed.website/zenpower3/";
     rev = "c176fdb0d5bcba6ba2aba99ea36812e40f47751f";
     sha256 = "sha256-d2WH8Zv7F0phZmEKcDiaak9On+Mo9bAFhMulT/N5FWI=";
   };

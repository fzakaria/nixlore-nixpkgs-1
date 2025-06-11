From: "Julius Michaelis" <gitter@liftm.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opensplat: patch for torch 2.6
Date: Wed, 11 Jun 2025 11:55:47 +0000
Message-ID: <415833.patch.a5fb3cbe21c1@nixpkgs.nixlore.dev>
In-Reply-To: <415833@nixpkgs.nixlore.dev>
References: <415833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415833/commits/a5fb3cbe21c1d4d1d4e0f18f27365a76879d98f4
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8c7f0a16b70a270ca9edc01c8b5a5eefb0d2f0ce)
---
 pkgs/by-name/op/opensplat/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/op/opensplat/package.nix b/pkgs/by-name/op/opensplat/package.nix
index 6dbe03103e21..a9372c86b8aa 100644
--- a/pkgs/by-name/op/opensplat/package.nix
+++ b/pkgs/by-name/op/opensplat/package.nix
@@ -16,6 +16,7 @@
   cudaSupport ? config.cudaSupport,
   cudaPackages,
   autoAddDriverRunpath,
+  fetchpatch2,
 }:
 let
   version = "1.1.4";
@@ -35,6 +36,13 @@ stdenv'.mkDerivation {
     hash = "sha256-u2UmD0O3sUWELYb4CjQE19i4HUjLMcaWqOinQH0PPTM=";
   };
 
+  patches = [
+    (fetchpatch2 {
+      url = "https://github.com/pierotofy/OpenSplat/commit/7fb96e86a43ac6cfd3eb3a7f6be190c5f2dbeb73.patch";
+      hash = "sha256-hWJWU/n1pRAAbExAYUap6CoSjIu2dzCToUmacSSpa0I=";
+    })
+  ];
+
   nativeBuildInputs =
     [
       cmake

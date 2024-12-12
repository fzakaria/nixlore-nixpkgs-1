From: "Jordan Williams" <jordan@jwillikers.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openslide: expose build system compiler to meson to fix cross build
Date: Thu, 12 Dec 2024 21:42:25 +0000
Message-ID: <364724.patch.8df52f3d8b0d@nixpkgs.nixlore.dev>
In-Reply-To: <364724@nixpkgs.nixlore.dev>
References: <364724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364724/commits/8df52f3d8b0db7dc0f67e204abd69bc8f1321a41
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8c9f891dba7e5d941db3a7ab252aba0c56021066)
---
 pkgs/by-name/op/openslide/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/op/openslide/package.nix b/pkgs/by-name/op/openslide/package.nix
index 799896f50f8f..4410526f6980 100644
--- a/pkgs/by-name/op/openslide/package.nix
+++ b/pkgs/by-name/op/openslide/package.nix
@@ -1,4 +1,5 @@
 {
+  buildPackages,
   lib,
   stdenv,
   fetchFromGitHub,
@@ -31,6 +32,10 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-9LvQ7FG/0E0WpFyIUyrL4Fvn60iYWejjbgdKHMVOFdI=";
   };
 
+  depsBuildBuild = [
+    buildPackages.stdenv.cc
+  ];
+
   nativeBuildInputs = [
     meson
     ninja

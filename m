From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] greybird: 3.23.3 -> 3.23.4
Date: Wed, 18 Dec 2024 14:39:35 +0000
Message-ID: <366177.patch.70a791a430f2@nixpkgs.nixlore.dev>
In-Reply-To: <366177@nixpkgs.nixlore.dev>
References: <366177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366177/commits/70a791a430f2bc2dfdd45b24893255331aed1862
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/shimmerproject/greybird/compare/v3.23.3...v3.23.4
---
 pkgs/by-name/gr/greybird/package.nix | 14 ++------------
 1 file changed, 2 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/gr/greybird/package.nix b/pkgs/by-name/gr/greybird/package.nix
index e78d49eff4de..74ea2873bbb5 100644
--- a/pkgs/by-name/gr/greybird/package.nix
+++ b/pkgs/by-name/gr/greybird/package.nix
@@ -1,7 +1,6 @@
 { lib
 , stdenv
 , fetchFromGitHub
-, fetchpatch
 , meson
 , ninja
 , pkg-config
@@ -14,24 +13,15 @@
 
 stdenv.mkDerivation rec {
   pname = "greybird";
-  version = "3.23.3";
+  version = "3.23.4";
 
   src = fetchFromGitHub {
     owner = "shimmerproject";
     repo = pname;
     rev = "v${version}";
-    sha256 = "+MZQ3FThuRFEfoARsF09B7POwytS5RgTs9zYzIHVtfg=";
+    hash = "sha256-De8y+LRQ26UKrUECLCcbCg7p9Z+aRssQ/7YzegAUPw4=";
   };
 
-  patches = [
-    # Fix label styles for xfdesktop 4.19
-    # https://github.com/shimmerproject/Greybird/pull/338
-    (fetchpatch {
-      url = "https://github.com/shimmerproject/Greybird/commit/7e4507d7713b2aaf41f8cfef2a1a9e214a4d8b6f.patch";
-      hash = "sha256-awXM2RgFIK/Ik5cJSy4IQYl+ic+XGQV0YwbL3SPclzQ=";
-    })
-  ];
-
   nativeBuildInputs = [
     meson
     ninja

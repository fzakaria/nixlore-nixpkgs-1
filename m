From: "MakiseKurisu" <MakiseKurisu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] innoextract: 1.9 -> 1.9-unstable-2025-02-06
Date: Sat, 15 Mar 2025 11:46:25 +0000
Message-ID: <390108.patch.f2244d88ecbd@nixpkgs.nixlore.dev>
In-Reply-To: <390108@nixpkgs.nixlore.dev>
References: <390108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390108/commits/f2244d88ecbd6c062edab4911fff88bbe7cf6843
X-GitHub-Login: MakiseKurisu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/innoextract/package.nix | 23 +++++++----------------
 1 file changed, 7 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/in/innoextract/package.nix b/pkgs/by-name/in/innoextract/package.nix
index 6e145f31300c..e6faaf372b1b 100644
--- a/pkgs/by-name/in/innoextract/package.nix
+++ b/pkgs/by-name/in/innoextract/package.nix
@@ -1,8 +1,7 @@
 {
   lib,
   stdenv,
-  fetchurl,
-  fetchpatch,
+  fetchFromGitHub,
   cmake,
   makeWrapper,
   boost,
@@ -14,23 +13,15 @@
 
 stdenv.mkDerivation rec {
   pname = "innoextract";
-  version = "1.9";
+  version = "1.9-unstable-2025-02-06";
 
-  src = fetchurl {
-    url = "https://constexpr.org/innoextract/files/innoextract-${version}.tar.gz";
-    sha256 = "09l1z1nbl6ijqqwszdwch9mqr54qb7df0wp2sd77v17dq6gsci33";
+  src = fetchFromGitHub {
+    owner = "dscharrer";
+    repo = "innoextract";
+    rev = "6e9e34ed0876014fdb46e684103ef8c3605e382e";
+    hash = "sha256-bgACPDo1phjIiwi336JEB1UAJKyL2NmCVOhyZxBFLJo=";
   };
 
-  patches = [
-    # Fix boost-1.86 build:
-    #   https://github.com/dscharrer/innoextract/pull/169
-    (fetchpatch {
-      name = "boost-1.86.patch";
-      url = "https://github.com/dscharrer/innoextract/commit/264c2fe6b84f90f6290c670e5f676660ec7b2387.patch";
-      hash = "sha256-QYwrqLXC7FE4oYi6G1erpX/RUUtS5zNBv7/fO7AdZQg=";
-    })
-  ];
-
   buildInputs = [
     xz
     boost

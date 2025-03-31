From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnucash: 5.10 -> 5.11
Date: Mon, 31 Mar 2025 18:07:32 +0000
Message-ID: <394973.patch.9eb74228d0d7@nixpkgs.nixlore.dev>
In-Reply-To: <394973@nixpkgs.nixlore.dev>
References: <394973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394973/commits/9eb74228d0d7ea36114b9e64f6799bf5977e929d
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnucash/package.nix | 17 ++---------------
 1 file changed, 2 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/gn/gnucash/package.nix b/pkgs/by-name/gn/gnucash/package.nix
index 0646e82f9032..3d9cc47f9bb9 100644
--- a/pkgs/by-name/gn/gnucash/package.nix
+++ b/pkgs/by-name/gn/gnucash/package.nix
@@ -3,7 +3,6 @@
   stdenv,
   fetchFromGitHub,
   fetchurl,
-  fetchpatch,
   aqbanking,
   boost,
   cmake,
@@ -30,12 +29,12 @@
 
 stdenv.mkDerivation rec {
   pname = "gnucash";
-  version = "5.10";
+  version = "5.11";
 
   # raw source code doesn't work out of box; fetchFromGitHub not usable
   src = fetchurl {
     url = "https://github.com/Gnucash/gnucash/releases/download/${version}/gnucash-${version}.tar.bz2";
-    hash = "sha256-eJ2fNpjuW4ZyAnmjo+EOd0QhDhLFJa5/A9MvpwQHrZM=";
+    hash = "sha256-a6QjE6qqmbXwf/bk28WLM/v19L5ukRN2cB1lwm/U3r4=";
   };
 
   nativeBuildInputs = [
@@ -80,18 +79,6 @@ stdenv.mkDerivation rec {
     ./0003-remove-valgrind.patch
     # this patch makes gnucash exec the Finance::Quote wrapper directly
     ./0004-exec-fq-wrapper.patch
-    # this patch fixes the build against icu 76
-    (fetchpatch {
-      name = "icu-76.patch";
-      url = "https://github.com/Gnucash/gnucash/commit/579eed1facc0f7834ea70b1a342ebca0f125d788.patch";
-      hash = "sha256-XzRPHDPxt2TfeqO48vaNEcfF58neVDMxVqkPKrG5xoM=";
-    })
-    # fixes QIF imports: https://bugs.gnucash.org/show_bug.cgi?id=799492
-    (fetchpatch {
-      name = "qif-import.patch";
-      url = "https://github.com/Gnucash/gnucash/commit/6531d3e46b7bee1add61aa6c6aaf8fb1f889a586.patch";
-      hash = "sha256-Lque2w9X9yencNVzI/DfuE3H2dN46yVNnbBdiEQE6/4=";
-    })
   ];
 
   # this needs to be an environment variable and not a cmake flag to suppress

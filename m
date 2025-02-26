From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnucash: fix build against icu 76
Date: Wed, 26 Feb 2025 04:15:32 +0000
Message-ID: <385168.patch.b826306133ea@nixpkgs.nixlore.dev>
In-Reply-To: <385168@nixpkgs.nixlore.dev>
References: <385168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385168/commits/b826306133eaaf114540f3175fe85b883170c42d
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnucash/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gn/gnucash/package.nix b/pkgs/by-name/gn/gnucash/package.nix
index 41ff75e4aa3f..e37c2b170739 100644
--- a/pkgs/by-name/gn/gnucash/package.nix
+++ b/pkgs/by-name/gn/gnucash/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitHub,
   fetchurl,
-  fetchpatch2,
+  fetchpatch,
   aqbanking,
   boost,
   cmake,
@@ -80,6 +80,12 @@ stdenv.mkDerivation rec {
     ./0003-remove-valgrind.patch
     # this patch makes gnucash exec the Finance::Quote wrapper directly
     ./0004-exec-fq-wrapper.patch
+    # this patch fixes the build against icu 76
+    (fetchpatch {
+      name = "icu-76.patch";
+      url = "https://github.com/Gnucash/gnucash/commit/579eed1facc0f7834ea70b1a342ebca0f125d788.patch";
+      hash = "sha256-XzRPHDPxt2TfeqO48vaNEcfF58neVDMxVqkPKrG5xoM=";
+    })
   ];
 
   # this needs to be an environment variable and not a cmake flag to suppress

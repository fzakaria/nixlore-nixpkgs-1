From: "Pavol Rusnak" <pavol@rusnak.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] magma: remove no longer necessary rocmPackages version check
Date: Mon, 14 Apr 2025 15:20:07 +0000
Message-ID: <398593.patch.531cc317c408@nixpkgs.nixlore.dev>
In-Reply-To: <398593@nixpkgs.nixlore.dev>
References: <398593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398593/commits/531cc317c408899acc0acb72f654e9e0e560ed1d
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

because now we have ROCm 6.3.3
---
 pkgs/development/libraries/science/math/magma/generic.nix | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/pkgs/development/libraries/science/math/magma/generic.nix b/pkgs/development/libraries/science/math/magma/generic.nix
index ff3cab98b4f7..e68949dd3290 100644
--- a/pkgs/development/libraries/science/math/magma/generic.nix
+++ b/pkgs/development/libraries/science/math/magma/generic.nix
@@ -254,11 +254,6 @@ stdenv.mkDerivation {
       || !(cudaSupport || rocmSupport) # At least one back-end enabled
       || (cudaSupport && rocmSupport) # Mutually exclusive
       || (cudaSupport && strings.versionOlder version "2.7.1" && cudaPackages_11 == null)
-      || (rocmSupport && strings.versionOlder version "2.8.0" && rocmPackages_5 == null)
-      || (
-        rocmSupport
-        && strings.versionAtLeast version "2.8.0"
-        && strings.versionOlder rocmPackages.clr.version "6.3"
-      );
+      || (rocmSupport && strings.versionOlder version "2.8.0" && rocmPackages_5 == null);
   };
 }

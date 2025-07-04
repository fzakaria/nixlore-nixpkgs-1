From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 024/100] haskellPackages.JuicyPixels-jpeg-turbo: also disable tests
Date: Fri, 04 Jul 2025 14:09:24 +0000
Message-ID: <422427.patch.bbb13daacc15@nixpkgs.nixlore.dev>
In-Reply-To: <422427@nixpkgs.nixlore.dev>
References: <422427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422427/commits/bbb13daacc156a67eb57d26fa2a78ef94fbac7f2
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package is affected by the same problem as jpeg-turbo,
missing test files in the sdist.
---
 pkgs/development/haskell-modules/configuration-common.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index fc0cc8329840..1c07abc0c99f 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -449,6 +449,7 @@ with haskellLib;
 
   # Missing test file https://gitlab.com/dpwiz/hs-jpeg-turbo/-/issues/1
   jpeg-turbo = dontCheck super.jpeg-turbo;
+  JuicyPixels-jpeg-turbo = dontCheck super.JuicyPixels-jpeg-turbo;
 
   # Fixes compilation for basement on i686 for GHC >= 9.4
   # https://github.com/haskell-foundation/foundation/pull/573

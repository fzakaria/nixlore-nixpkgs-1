From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ponyc: fix build
Date: Fri, 31 May 2024 10:10:47 +0000
Message-ID: <316113.patch.56b17b4a88b1@nixpkgs.nixlore.dev>
In-Reply-To: <316113@nixpkgs.nixlore.dev>
References: <316113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316113/commits/56b17b4a88b1ada31601073b8163d32980b2d289
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 109539a1820a..3472a5fd96b2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16518,7 +16518,7 @@ with pkgs;
 
   ponyc = callPackage ../development/compilers/ponyc {
     # Upstream pony no longer supports GCC
-    stdenv = llvmPackages.stdenv;
+    stdenv = llvmPackages_16.stdenv;
   };
 
   blaze = callPackage ../development/libraries/blaze { };

From: "Pavol Rusnak" <pavol@rusnak.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] adaptivecpp: fix cuda build
Date: Fri, 21 Feb 2025 21:55:24 +0000
Message-ID: <384055.patch.ccb9ff29d5c5@nixpkgs.nixlore.dev>
In-Reply-To: <384055@nixpkgs.nixlore.dev>
References: <384055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384055/commits/ccb9ff29d5c571c3afd2cff5deee61edae9440ba
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ad/adaptivecpp/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ad/adaptivecpp/package.nix b/pkgs/by-name/ad/adaptivecpp/package.nix
index f84bbdca6535..909a4bafc375 100644
--- a/pkgs/by-name/ad/adaptivecpp/package.nix
+++ b/pkgs/by-name/ad/adaptivecpp/package.nix
@@ -37,6 +37,11 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "sha256-ZwHDiwv1ybC+2UhiOe2f7fnfqcul+CD9Uta8PT9ICr4=";
   };
 
+  # do not use old FindCUDA cmake module
+  postPatch = ''
+    rm cmake/FindCUDA.cmake
+  '';
+
   # we may be able to get away with just wrapping hipcc and nothing more
   # this is mainly so that if acpp tries doing <PATH_TO_HIPCC>/../amdgcn/bitcode
   rocmMerged = symlinkJoin {

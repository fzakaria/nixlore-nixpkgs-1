From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] knightos-scas: fix build if clang
Date: Sun, 21 Apr 2024 19:27:02 +0000
Message-ID: <305821.patch.f3b1c9618441@nixpkgs.nixlore.dev>
In-Reply-To: <305821@nixpkgs.nixlore.dev>
References: <305821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305821/commits/f3b1c9618441411ccab8c0e8448bc38b41d5d750
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index eeec06253147..52e6251cbd19 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16423,7 +16423,9 @@ with pkgs;
 
   knightos-mktiupgrade = callPackage ../development/tools/knightos/mktiupgrade { };
 
-  knightos-scas = callPackage ../development/tools/knightos/scas { };
+  knightos-scas = callPackage ../development/tools/knightos/scas {
+    stdenv = if stdenv.cc.isClang then llvmPackages_15.stdenv else stdenv;
+  };
 
   knightos-z80e = callPackage ../development/tools/knightos/z80e { };
 

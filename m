From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iverilog: set correct build compilers
Date: Tue, 31 Dec 2024 10:42:48 +0000
Message-ID: <369623.patch.fbc141246d8b@nixpkgs.nixlore.dev>
In-Reply-To: <369623@nixpkgs.nixlore.dev>
References: <369623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369623/commits/fbc141246d8b6352853b6a6a325c74499dc972bd
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/iv/iverilog/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/iv/iverilog/package.nix b/pkgs/by-name/iv/iverilog/package.nix
index 6ae58d945ad1..d018d650dbbe 100644
--- a/pkgs/by-name/iv/iverilog/package.nix
+++ b/pkgs/by-name/iv/iverilog/package.nix
@@ -13,6 +13,7 @@
   python3,
   readline,
   zlib,
+  buildPackages,
 }:
 
 stdenv.mkDerivation rec {
@@ -33,8 +34,8 @@ stdenv.mkDerivation rec {
     gperf
   ];
 
-  CC_FOR_BUILD = "${stdenv.cc}/bin/cc";
-  CXX_FOR_BUILD = "${stdenv.cc}/bin/c++";
+  CC_FOR_BUILD = "${buildPackages.stdenv.cc}/bin/cc";
+  CXX_FOR_BUILD = "${buildPackages.stdenv.cc}/bin/c++";
 
   patches = [
     # NOTE(jleightcap): `-Werror=format-security` warning patched shortly after release, backport the upstream fix

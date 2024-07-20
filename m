From: "Matteo Pacini" <matteo@codecraft.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opencv2: fix clang builds
Date: Sat, 20 Jul 2024 17:21:41 +0000
Message-ID: <328702.patch.aaa1d5d0fbd5@nixpkgs.nixlore.dev>
In-Reply-To: <328702@nixpkgs.nixlore.dev>
References: <328702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328702/commits/aaa1d5d0fbd5062c970d17bbe960d2b5ce6eeafa
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/opencv/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/opencv/default.nix b/pkgs/development/libraries/opencv/default.nix
index 06cc02c47c94..91201cb57625 100644
--- a/pkgs/development/libraries/opencv/default.nix
+++ b/pkgs/development/libraries/opencv/default.nix
@@ -56,6 +56,8 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ cmake pkg-config unzip ];
 
+  CXXFLAGS = lib.optionalString stdenv.cc.isClang "-std=c++14";
+
   env.NIX_CFLAGS_COMPILE = lib.optionalString enableEXR "-I${ilmbase.dev}/include/OpenEXR";
 
   cmakeFlags = [

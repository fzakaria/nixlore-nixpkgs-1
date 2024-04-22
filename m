From: "Gavin Zhao" <git@gzgz.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/14] rocmPackages.rocm-device-libs: update to 6.1.2
Date: Mon, 22 Apr 2024 06:14:11 +0000
Message-ID: <305920.patch.544509b852e1@nixpkgs.nixlore.dev>
In-Reply-To: <305920@nixpkgs.nixlore.dev>
References: <305920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305920/commits/544509b852e1fd50221d31603bc2ed52fed12858
X-GitHub-Login: GZGavinZhao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Gavin Zhao <git@gzgz.dev>
---
 .../rocm-modules/6/rocm-device-libs/default.nix           | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/rocm-modules/6/rocm-device-libs/default.nix b/pkgs/development/rocm-modules/6/rocm-device-libs/default.nix
index defcf2e60ecb..ab372e76dd9d 100644
--- a/pkgs/development/rocm-modules/6/rocm-device-libs/default.nix
+++ b/pkgs/development/rocm-modules/6/rocm-device-libs/default.nix
@@ -14,15 +14,17 @@ let
     else throw "Unsupported ROCm LLVM platform";
 in stdenv.mkDerivation (finalAttrs: {
   pname = "rocm-device-libs";
-  version = "6.0.2";
+  version = "6.1.2";
 
   src = fetchFromGitHub {
     owner = "ROCm";
-    repo = "ROCm-Device-Libs";
+    repo = "llvm-project";
     rev = "rocm-${finalAttrs.version}";
-    hash = "sha256-7XG7oSkJ3EPWTYGea0I50eB1/DPMD5agmjctxZYTbLQ=";
+    hash = "sha256-+pe3e65Ri5zOOYvoSUiN0Rto/Ss8OyRfqxRifToAO7g=";
   };
 
+  sourceRoot = "${finalAttrs.src.name}/amd/device-libs";
+
   patches = [ ./cmake.patch ];
 
   nativeBuildInputs = [

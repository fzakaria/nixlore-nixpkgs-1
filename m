From: "Reno Dakota" <paparodeo@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] superlu: fix darwin
Date: Sat, 21 Dec 2024 14:00:32 +0000
Message-ID: <367110.patch.6e276fd5e388@nixpkgs.nixlore.dev>
In-Reply-To: <367110@nixpkgs.nixlore.dev>
References: <367110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367110/commits/6e276fd5e3881fee11b852f631d9ae7d31f9e4ea
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The update from 5.2.1 -> 7.0.0 causes superlu segfaults running the
tests when linked with Accelerate due to superlu using the single
precision interface.  Set the Blas vendor to Generic to prevent cmake
from using Accelerate and use the nixpkgs provided blas/lapack
libraries.
---
 pkgs/by-name/su/superlu/package.nix | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/su/superlu/package.nix b/pkgs/by-name/su/superlu/package.nix
index c0877e7150b4..4487dedf7e08 100644
--- a/pkgs/by-name/su/superlu/package.nix
+++ b/pkgs/by-name/su/superlu/package.nix
@@ -45,10 +45,16 @@ stdenv.mkDerivation (finalAttrs: {
 
   propagatedBuildInputs = [ blas ];
 
-  cmakeFlags = [
-    (lib.cmakeBool "BUILD_SHARED_LIBS" true)
-    (lib.cmakeBool "enable_fortran" true)
-  ];
+  cmakeFlags =
+    [
+      (lib.cmakeBool "BUILD_SHARED_LIBS" true)
+      (lib.cmakeBool "enable_fortran" true)
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      # prevent cmake from using Accelerate, which causes tests to segfault
+      # https://github.com/xiaoyeli/superlu/issues/155
+      "-DBLA_VENDOR=Generic"
+    ];
 
   doCheck = true;
 

From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocl-icd: fix cross to musl
Date: Fri, 02 May 2025 12:06:19 +0000
Message-ID: <403606.patch.b9c6199cd808@nixpkgs.nixlore.dev>
In-Reply-To: <403606@nixpkgs.nixlore.dev>
References: <403606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403606/commits/b9c6199cd808ab43d4ee070f207648fe89453b93
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As with several other packages, we have to tell autoconf to please
assume malloc works properly.
---
 pkgs/by-name/oc/ocl-icd/package.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/oc/ocl-icd/package.nix b/pkgs/by-name/oc/ocl-icd/package.nix
index ba360ae32f75..3c44fa98db25 100644
--- a/pkgs/by-name/oc/ocl-icd/package.nix
+++ b/pkgs/by-name/oc/ocl-icd/package.nix
@@ -26,9 +26,14 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ opencl-headers ] ++ lib.optionals stdenv.hostPlatform.isWindows [ windows.dlfcn ];
 
-  configureFlags = [
-    "--enable-custom-vendordir=/run/opengl-driver/etc/OpenCL/vendors"
-  ];
+  configureFlags =
+    [
+      "--enable-custom-vendordir=/run/opengl-driver/etc/OpenCL/vendors"
+    ]
+    ++ lib.optionals (!lib.systems.equals stdenv.buildPlatform stdenv.hostPlatform) [
+      "ac_cv_func_malloc_0_nonnull=yes"
+      "ac_cv_func_realloc_0_nonnull=yes"
+    ];
 
   # fixes: can't build x86_64-w64-mingw32 shared library unless -no-undefined is specified
   makeFlags = lib.optionals stdenv.hostPlatform.isWindows [ "LDFLAGS=-no-undefined" ];

From: "Mathew Polzin" <matt.polzin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netcdf: fix darwin and more broadly clang builds
Date: Sun, 28 Jul 2024 14:57:37 +0000
Message-ID: <330670.patch.fa0b3b9392e6@nixpkgs.nixlore.dev>
In-Reply-To: <330670@nixpkgs.nixlore.dev>
References: <330670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330670/commits/fa0b3b9392e637c5a21e114800a755aae244f542
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/netcdf/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/libraries/netcdf/default.nix b/pkgs/development/libraries/netcdf/default.nix
index 0796e7997d50..65e8b6f46dfd 100644
--- a/pkgs/development/libraries/netcdf/default.nix
+++ b/pkgs/development/libraries/netcdf/default.nix
@@ -52,6 +52,11 @@ in stdenv.mkDerivation rec {
     inherit mpiSupport mpi;
   };
 
+  env.NIX_CFLAGS_COMPILE =
+    # Suppress incompatible function pointer errors when building with newer versions of clang 16.
+    # tracked upstream here: https://github.com/Unidata/netcdf-c/issues/2715
+    lib.optionalString stdenv.cc.isClang "-Wno-error=incompatible-function-pointer-types";
+
   configureFlags = [
       "--enable-netcdf-4"
       "--enable-dap"

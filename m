From: "Jan Solanti" <jhs@psonet.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] pocl: 4.0 -> 6.0
Date: Tue, 17 Oct 2023 22:39:45 +0000
Message-ID: <261736.patch.3ba13bf12bbc@nixpkgs.nixlore.dev>
In-Reply-To: <261736@nixpkgs.nixlore.dev>
References: <261736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261736/commits/3ba13bf12bbcbcbbdd4321b2c36ca683a5170dce
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/pocl/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/po/pocl/package.nix b/pkgs/by-name/po/pocl/package.nix
index bb3fdb5f0f07..236b051b796d 100644
--- a/pkgs/by-name/po/pocl/package.nix
+++ b/pkgs/by-name/po/pocl/package.nix
@@ -5,7 +5,7 @@
 , cmake
 , pkg-config
 , hwloc
-, llvmPackages_16
+, llvmPackages_18
 , lttng-ust
 , ocl-icd
 , python3
@@ -14,7 +14,7 @@
 }:
 
 let
-  llvmPackages = llvmPackages_16;
+  llvmPackages = llvmPackages_18;
   clang = llvmPackages.clangUseLLVM;
   # Workaround to make sure libclang finds libgcc.a and libgcc_s.so when
   # invoked from within libpocl
@@ -32,13 +32,13 @@ let
   '';
 in stdenv.mkDerivation (finalAttrs: {
   pname = "pocl";
-  version = "4.0";
+  version = "6.0";
 
   src = fetchFromGitHub {
     owner = "pocl";
     repo = "pocl";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-Uo4Np4io1s/NMK+twX36PLBFP0j5j/0NkkBvS2Zv9ng=";
+    sha256 = "sha256-NHR9yrI6Odb/s/OBnEVifdcLEXvwqzAMZWpGViv2cJg=";
   };
 
   cmakeFlags = [

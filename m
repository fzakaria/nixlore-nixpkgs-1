From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 059/100] pocl: fix icd support
Date: Tue, 22 Apr 2025 01:03:59 +0000
Message-ID: <400707.patch.d60250f164be@nixpkgs.nixlore.dev>
In-Reply-To: <400707@nixpkgs.nixlore.dev>
References: <400707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400707/commits/d60250f164bea6de7f9503f5ba5040c344434cbd
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Enable icd support requires both ocl-icd and opencl-headers.
---
 pkgs/by-name/po/pocl/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/po/pocl/package.nix b/pkgs/by-name/po/pocl/package.nix
index 4f1d93a72eb8..ff5e71d99904 100644
--- a/pkgs/by-name/po/pocl/package.nix
+++ b/pkgs/by-name/po/pocl/package.nix
@@ -11,6 +11,7 @@
   spirv-llvm-translator,
   spirv-tools,
   lttng-ust,
+  opencl-headers,
   ocl-icd,
   python3,
   runCommand,
@@ -71,6 +72,7 @@ stdenv.mkDerivation (finalAttrs: {
     llvmPackages.llvm
     llvmPackages.libclang
     lttng-ust
+    opencl-headers
     ocl-icd
     spirv-tools
     spirv-llvm-translator

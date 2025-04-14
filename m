From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] pocl: fix icd support
Date: Mon, 14 Apr 2025 19:45:17 +0000
Message-ID: <398653.patch.420b2d6899cd@nixpkgs.nixlore.dev>
In-Reply-To: <398653@nixpkgs.nixlore.dev>
References: <398653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398653/commits/420b2d6899cd031de73eab5211639c858cd24278
X-GitHub-Login: qbisi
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

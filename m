From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bpftools: fix build
Date: Sun, 09 Feb 2025 21:22:23 +0000
Message-ID: <380729.patch.b86432cf5fe4@nixpkgs.nixlore.dev>
In-Reply-To: <380729@nixpkgs.nixlore.dev>
References: <380729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380729/commits/b86432cf5fe4736af60ca9d21afe83f5c55e6a8c
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../include-asm-types-for-ppc64le.patch       | 13 ----------
 pkgs/by-name/bp/bpftools/package.nix          | 24 -------------------
 2 files changed, 37 deletions(-)
 delete mode 100644 pkgs/by-name/bp/bpftools/include-asm-types-for-ppc64le.patch

diff --git a/pkgs/by-name/bp/bpftools/include-asm-types-for-ppc64le.patch b/pkgs/by-name/bp/bpftools/include-asm-types-for-ppc64le.patch
deleted file mode 100644
index 47c8f8077a5a..000000000000
--- a/pkgs/by-name/bp/bpftools/include-asm-types-for-ppc64le.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/tools/include/uapi/linux/types.h b/tools/include/uapi/linux/types.h
-index 91fa51a9c31d..bfbd9b47277f 100644
---- a/tools/include/uapi/linux/types.h
-+++ b/tools/include/uapi/linux/types.h
-@@ -2,7 +2,7 @@
- #ifndef _UAPI_LINUX_TYPES_H
- #define _UAPI_LINUX_TYPES_H
- 
--#include <asm-generic/int-ll64.h>
-+#include <asm/types.h>
- 
- /* copied from linux:include/uapi/linux/types.h */
- #define __bitwise
diff --git a/pkgs/by-name/bp/bpftools/package.nix b/pkgs/by-name/bp/bpftools/package.nix
index 6c3badae4411..19841f776862 100644
--- a/pkgs/by-name/bp/bpftools/package.nix
+++ b/pkgs/by-name/bp/bpftools/package.nix
@@ -23,30 +23,6 @@ stdenv.mkDerivation rec {
 
   separateDebugInfo = true;
 
-  patches = [
-    # fix unknown type name '__vector128' on ppc64le
-    ./include-asm-types-for-ppc64le.patch
-    # fix build for riscv64
-    (fetchpatch {
-      # libbpf: Add missing per-arch include path
-      # https://patchwork.kernel.org/project/linux-riscv/patch/20240927131355.350918-1-bjorn@kernel.org/
-      url = "https://patchwork.kernel.org/project/linux-riscv/patch/20240927131355.350918-1-bjorn@kernel.org/raw/";
-      hash = "sha256-edXY/ejHW5L7rGgY5B2GmVZxUgnLdBadNhBOSAgcL7M=";
-    })
-    (fetchpatch {
-      # selftests: bpf: Add missing per-arch include path
-      # https://patchwork.kernel.org/project/linux-riscv/patch/20240927131355.350918-2-bjorn@kernel.org/
-      url = "https://patchwork.kernel.org/project/linux-riscv/patch/20240927131355.350918-2-bjorn@kernel.org/raw/";
-      hash = "sha256-7yNWE/L/qd3vcLtJYoSyGxB3ytySlr20R0D3t5ni2Fc=";
-    })
-    (fetchpatch {
-      # tools: Override makefile ARCH variable if defined, but empty
-      # https://patchwork.kernel.org/project/linux-riscv/patch/20241127101748.165693-1-bjorn@kernel.org/
-      url = "https://patchwork.kernel.org/project/linux-riscv/patch/20241127101748.165693-1-bjorn@kernel.org/raw/";
-      hash = "sha256-y8N71Hm1XfX9g3S6PzW2m7Lxp6wQQMfQE9L0QNt8cYY=";
-    })
-  ];
-
   depsBuildBuild = [ buildPackages.stdenv.cc ];
   nativeBuildInputs = [
     python3

From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bpftools: Re-apply patch to fix build on powerpc64*
Date: Fri, 04 Jul 2025 11:48:59 +0000
Message-ID: <422391.patch.6ffc64b81b50@nixpkgs.nixlore.dev>
In-Reply-To: <422391@nixpkgs.nixlore.dev>
References: <422391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422391/commits/6ffc64b81b50ccb9e5b99af19f49b609e7a33775
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../bpftools/include-asm-types-for-powerpc64.patch   | 12 ++++++++++++
 pkgs/by-name/bp/bpftools/package.nix                 |  6 ++++++
 2 files changed, 18 insertions(+)
 create mode 100644 pkgs/by-name/bp/bpftools/include-asm-types-for-powerpc64.patch

diff --git a/pkgs/by-name/bp/bpftools/include-asm-types-for-powerpc64.patch b/pkgs/by-name/bp/bpftools/include-asm-types-for-powerpc64.patch
new file mode 100644
index 000000000000..9d0a1930dcf0
--- /dev/null
+++ b/pkgs/by-name/bp/bpftools/include-asm-types-for-powerpc64.patch
@@ -0,0 +1,12 @@
+diff '--color=auto' -ruN a/tools/include/uapi/linux/types.h b/tools/include/uapi/linux/types.h
+--- a/tools/include/uapi/linux/types.h	2025-05-18 06:26:10.000000000 +0000
++++ b/tools/include/uapi/linux/types.h	2025-07-04 08:00:39.772748792 +0000
+@@ -2,7 +2,7 @@
+ #ifndef _UAPI_LINUX_TYPES_H
+ #define _UAPI_LINUX_TYPES_H
+ 
+-#include <asm-generic/int-ll64.h>
++#include <asm/types.h>
+ 
+ /* copied from linux:include/uapi/linux/types.h */
+ #define __bitwise
diff --git a/pkgs/by-name/bp/bpftools/package.nix b/pkgs/by-name/bp/bpftools/package.nix
index ada5e96b0ab7..c94bd1d3cd69 100644
--- a/pkgs/by-name/bp/bpftools/package.nix
+++ b/pkgs/by-name/bp/bpftools/package.nix
@@ -22,6 +22,12 @@ stdenv.mkDerivation rec {
 
   separateDebugInfo = true;
 
+  patches = [
+    # fix unknown type name '__vector128' on powerpc64*
+    # https://www.spinics.net/lists/bpf/msg28613.html
+    ./include-asm-types-for-powerpc64.patch
+  ];
+
   depsBuildBuild = [ buildPackages.stdenv.cc ];
   nativeBuildInputs = [
     python3

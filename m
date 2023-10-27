From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib/systems: add aarch64-windows
Date: Fri, 27 Oct 2023 06:43:41 +0000
Message-ID: <263714.patch.6cde9bdc56dc@nixpkgs.nixlore.dev>
In-Reply-To: <263714@nixpkgs.nixlore.dev>
References: <263714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263714/commits/6cde9bdc56dcead4d5db4a86c61e6b2961f1b278
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building compiler-rt for aarch64-windows is possible and yield a working LLVM cross-compiler to
aarch64-windows.

Tested via:

```
NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1 nix-build -E '(import <nixpkgs> { crossSystem = { config = "aarch64-windows"; libc = null; rustc.config = "aarch64-unknown-uefi"; useLLVM = true; }; }).lanzaboote-stub'
```

(can work with any UEFI binary you have at your disposal in your
nixpkgs.)

and then, you can run the UEFI result using QEMU and AArch64 UEFI binaries.
---
 lib/systems/doubles.nix | 2 +-
 lib/tests/systems.nix   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/lib/systems/doubles.nix b/lib/systems/doubles.nix
index 13f029ee1f40..22329e7def54 100644
--- a/lib/systems/doubles.nix
+++ b/lib/systems/doubles.nix
@@ -55,7 +55,7 @@ let
     "wasm64-wasi" "wasm32-wasi"
 
     # Windows
-    "x86_64-windows" "i686-windows"
+    "aarch64-windows" "x86_64-windows" "i686-windows"
   ];
 
   allParsed = map parse.mkSystemFromString all;
diff --git a/lib/tests/systems.nix b/lib/tests/systems.nix
index e142ff307fbd..19939b49a10f 100644
--- a/lib/tests/systems.nix
+++ b/lib/tests/systems.nix
@@ -60,7 +60,7 @@ lib.runTests (
   testlinux = mseteq linux [ "aarch64-linux" "armv5tel-linux" "armv6l-linux" "armv7a-linux" "armv7l-linux" "i686-linux" "loongarch64-linux" "m68k-linux" "microblaze-linux" "microblazeel-linux" "mips-linux" "mips64-linux" "mips64el-linux" "mipsel-linux" "powerpc64-linux" "powerpc64le-linux" "riscv32-linux" "riscv64-linux" "s390-linux" "s390x-linux" "x86_64-linux" ];
   testnetbsd = mseteq netbsd [ "aarch64-netbsd" "armv6l-netbsd" "armv7a-netbsd" "armv7l-netbsd" "i686-netbsd" "m68k-netbsd" "mipsel-netbsd" "powerpc-netbsd" "riscv32-netbsd" "riscv64-netbsd" "x86_64-netbsd" ];
   testopenbsd = mseteq openbsd [ "i686-openbsd" "x86_64-openbsd" ];
-  testwindows = mseteq windows [ "i686-cygwin" "x86_64-cygwin" "i686-windows" "x86_64-windows" ];
+  testwindows = mseteq windows [ "i686-cygwin" "x86_64-cygwin" "i686-windows" "x86_64-windows" "aarch64-windows" ];
   testunix = mseteq unix (linux ++ darwin ++ freebsd ++ openbsd ++ netbsd ++ illumos ++ cygwin ++ redox);
 })
 

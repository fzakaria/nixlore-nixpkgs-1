From: "Jade Lovelace" <software@lfcode.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stdenv: fix isILP32 on i686
Date: Wed, 08 May 2024 05:17:29 +0000
Message-ID: <310022.patch.2488a17a1f80@nixpkgs.nixlore.dev>
In-Reply-To: <310022@nixpkgs.nixlore.dev>
References: <310022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310022/commits/2488a17a1f80ffce03818f21c118fc08c371d2dd
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i686 is ILP32 in both clang and gcc: https://gcc.gnu.org/pipermail/gcc-patches/2020-May/545368.html

Clang actually sets `__ILP32__` on all 32 bit targets, but gcc is very
sparing, doing it, I think, only on aarch64 (32 bit abi), mips64 (32 bit
abi) and x32 and i686/i386. Probably the reasonable move is that this
thing references whatever gcc is doing, since Clang is just `is32Bit`.
---
 lib/systems/inspect.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/lib/systems/inspect.nix b/lib/systems/inspect.nix
index ebc7ab366876..24b12e804cf8 100644
--- a/lib/systems/inspect.nix
+++ b/lib/systems/inspect.nix
@@ -84,7 +84,11 @@ rec {
 
     is32bit        = { cpu = { bits = 32; }; };
     is64bit        = { cpu = { bits = 64; }; };
-    isILP32        = [ { cpu = { family = "wasm"; bits = 32; }; } ] ++
+    isILP32        = [ { cpu = { family = "wasm"; bits = 32; }; }
+                       # n.b. clang defines __ILP32__ for all 32 bit architectures
+                       # gcc defines __ILP32__ for x86 32 bit and aarch64 32 bit
+                       { cpu = { family = "x86"; bits = 32; }; }
+                     ] ++
                      map (a: { abi = { abi = a; }; }) [ "n32" "ilp32" "x32" ];
     isBigEndian    = { cpu = { significantByte = significantBytes.bigEndian; }; };
     isLittleEndian = { cpu = { significantByte = significantBytes.littleEndian; }; };

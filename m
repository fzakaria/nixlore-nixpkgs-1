From: "midnightveil" <midnight@trainwit.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] riscv{32,64}-embedded: build multilib gcc by default
Date: Sun, 02 Feb 2025 13:09:57 +0000
Message-ID: <378811.patch.bec213576be3@nixpkgs.nixlore.dev>
In-Reply-To: <378811@nixpkgs.nixlore.dev>
References: <378811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378811/commits/bec213576be34870f65b1b94ed398369d8d49f57
X-GitHub-Login: midnightveil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Furthermore, we only enableMultilib when building a libc, since
it shouldn't matter then.

Most compiled riscv-unknown-elf toolchains have the multilib for soft/
hard float. Debian enables extra 'multilibs' on top of the default set:
https://salsa.debian.org/debian/gcc-riscv64-unknown-elf/-/blob/20c71585bc7e5f9fa3f30eb7eb614bcebe745451/debian/patches/0002-Add-more-multi-lib-for-rv32-and-rv64.patch
https://www.sifive.com/blog/all-aboard-part-5-risc-v-multilib

This has been tested on a real system, where previously compiling would
produce soft-float libraries which would then fail to link against the
hard-float libc. With this recompilation, it just works™.

For reference, `riscv64-none-elf-gcc --print-multi-lib` prints:

```
.;
rv32i/ilp32;@march=rv32i@mabi=ilp32
rv32im/ilp32;@march=rv32im@mabi=ilp32
rv32iac/ilp32;@march=rv32iac@mabi=ilp32
rv32imac/ilp32;@march=rv32imac@mabi=ilp32
rv32imafc/ilp32f;@march=rv32imafc@mabi=ilp32f
rv64imac/lp64;@march=rv64imac@mabi=lp64
rv64imafdc/lp64d;@march=rv64imafdc@mabi=lp64d
```

Two other alternatives were considered:

- Changing the default riscv64-embedded target to be the soft float
  variant. This is recommended by the sifive blog above as the
  most common embedded case. It would entail likely adding an extra
  riscv64-embedded-hf target, like arm has.
  As this is a potentially breaking change, this was avoided.
  Furthermore, there are many architectural variations that it wouldn't
  exposed all possibilities.

- Exposing a gccMultilib (precompiled in binary cache).
  This is possibly a nicer alternative, but requires extra effort to use.
  In contrast, most distro packages just use multilib, so nixpkgs would
  remain special by default.
---
 lib/systems/examples.nix                   | 4 ++++
 pkgs/development/compilers/gcc/default.nix | 2 +-
 2 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
index 223de50f67dd..3fce76bc8f1f 100644
--- a/lib/systems/examples.nix
+++ b/lib/systems/examples.nix
@@ -127,11 +127,15 @@ rec {
   riscv64-embedded = {
     config = "riscv64-none-elf";
     libc = "newlib";
+    # embedded riscv has various architectural extensions in common use
+    gcc.enableMultilib = true;
   };
 
   riscv32-embedded = {
     config = "riscv32-none-elf";
     libc = "newlib";
+    # embedded riscv has various architectural extensions in common use
+    gcc.enableMultilib = true;
   };
 
   mips64-embedded = {
diff --git a/pkgs/development/compilers/gcc/default.nix b/pkgs/development/compilers/gcc/default.nix
index 91d27aba7e2b..a68345f17352 100644
--- a/pkgs/development/compilers/gcc/default.nix
+++ b/pkgs/development/compilers/gcc/default.nix
@@ -20,7 +20,7 @@
 , zlib ? null
 , libucontext ? null
 , gnat-bootstrap ? null
-, enableMultilib ? false
+, enableMultilib ? !withoutTargetLibc && (stdenv.targetPlatform.gcc.enableMultilib or false) # only enable if with libc
 , enablePlugin ? stdenv.hostPlatform == stdenv.buildPlatform # Whether to support user-supplied plug-ins
 , name ? "gcc"
 , libcCross ? null

From: "Tethys Svensson" <freaken@freaken.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] Support the remaining pwntools architectures
Date: Wed, 04 Sep 2024 14:42:49 +0000
Message-ID: <339556.patch.6b78fd600335@nixpkgs.nixlore.dev>
In-Reply-To: <339556@nixpkgs.nixlore.dev>
References: <339556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339556/commits/6b78fd6003356b388ddc0113ed6bfb665d6c1939
X-GitHub-Login: TethysSvensson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/examples.nix                      | 34 ++++++++++++++++
 lib/systems/parse.nix                         |  6 +++
 .../python-modules/pwntools/default.nix       | 40 +++++++++++++------
 3 files changed, 68 insertions(+), 12 deletions(-)

diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
index 971f6b87364b..64c12c5dd855 100644
--- a/lib/systems/examples.nix
+++ b/lib/systems/examples.nix
@@ -163,6 +163,10 @@ rec {
     libc = "newlib";
   };
 
+  alpha = {
+    config = "alpha-unknown-linux-gnu";
+  };
+
   avr = {
     config = "avr";
   };
@@ -189,6 +193,19 @@ rec {
     config = "s390x-unknown-linux-gnu";
   };
 
+  sparc = {
+    config = "sparc-unknown-linux-gnu";
+  };
+
+  sparc64 = {
+    config = "sparc64-unknown-linux-gnu";
+  };
+
+  vax = {
+    config = "vax-unknown-linux-gnu";
+  };
+
+
   arm-embedded = {
     config = "arm-none-eabi";
     libc = "newlib";
@@ -215,6 +232,18 @@ rec {
     libc = "newlib";
   };
 
+  cris-embedded = {
+    config = "cris-none-elf";
+  };
+
+  ia64-embedded = {
+    config = "ia64-none-elf";
+  };
+
+  m68k-embedded = {
+    config = "m68k-none-elf";
+  };
+
   ppc-embedded = {
     config = "powerpc-none-eabi";
     libc = "newlib";
@@ -225,6 +254,11 @@ rec {
     libc = "newlib";
   };
 
+  ppc64-embedded = {
+    config = "powerpc64-none-elf";
+    libc = "newlib";
+  };
+
   i686-embedded = {
     config = "i686-elf";
     libc = "newlib";
diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
index a2ee288f2c1f..fc3d56dd1c30 100644
--- a/lib/systems/parse.nix
+++ b/lib/systems/parse.nix
@@ -159,6 +159,12 @@ rec {
 
     alpha    = { bits = 64; significantByte = littleEndian; family = "alpha"; };
 
+    cris    = { bits = 32; significantByte = littleEndian; family = "cris"; };
+
+    ia64    = { bits = 64; significantByte = bigEndian; family = "ia64"; };
+
+    vax    = { bits = 32; significantByte = littleEndian; family = "vax"; };
+
     rx       = { bits = 32; significantByte = littleEndian; family = "rx"; };
     msp430   = { bits = 16; significantByte = littleEndian; family = "msp430"; };
     avr      = { bits = 8; family = "avr"; };
diff --git a/pkgs/development/python-modules/pwntools/default.nix b/pkgs/development/python-modules/pwntools/default.nix
index 04a025265a6f..86249802e90e 100644
--- a/pkgs/development/python-modules/pwntools/default.nix
+++ b/pkgs/development/python-modules/pwntools/default.nix
@@ -29,36 +29,52 @@
   pkgsCross,
   withAllFeatures ? false,
   withAarch64 ? withAllFeatures,
+  withAlpha ? withAllFeatures,
   withAvr ? withAllFeatures,
   withAmd64 ? withAllFeatures,
   withArm ? withAllFeatures,
+  withCris ? withAllFeatures,
   withI386 ? withAllFeatures,
+  withIa64 ? withAllFeatures,
   withM68k ? withAllFeatures,
   withMips ? withAllFeatures,
   withMips64 ? withAllFeatures,
   withMsp430 ? withAllFeatures,
   withPowerpc ? withAllFeatures,
+  withPowerpc64 ? withAllFeatures,
   withRiscv32 ? withAllFeatures,
   withRiscv64 ? withAllFeatures,
   withS390 ? withAllFeatures,
+  withSparc ? withAllFeatures,
+  withSparc64 ? withAllFeatures,
+  withVax ? withAllFeatures,
 }:
 
 let
   debuggerName = lib.strings.getName debugger;
   binutilsList =
-    lib.optionals withAarch64 [ pkgsCross.aarch64-embedded.buildPackages.binutils ]
-    ++ lib.optionals withAvr [ pkgsCross.avr.buildPackages.binutils ]
-    ++ lib.optionals withAmd64 [ pkgsCross.x86_64-embedded.buildPackages.binutils ]
-    ++ lib.optionals withArm [ pkgsCross.arm-embedded.buildPackages.binutils ]
-    ++ lib.optionals withI386 [ pkgsCross.i686-embedded.buildPackages.binutils ]
-    ++ lib.optionals withM68k [ pkgsCross.m68k.buildPackages.binutils ]
-    ++ lib.optionals withMips [ pkgsCross.mips-embedded.buildPackages.binutils ]
-    ++ lib.optionals withMips64 [ pkgsCross.mips64-embedded.buildPackages.binutils ]
+    lib.optionals withAarch64 [ pkgsCross.aarch64-embedded.buildPackages.binutils-unwrapped ]
+    ++ lib.optionals withAlpha [ pkgsCross.alpha.buildPackages.binutils-unwrapped ]
+    ++ lib.optionals withAvr [ pkgsCross.avr.buildPackages.binutils-unwrapped ]
+    ++ lib.optionals withAmd64 [ pkgsCross.x86_64-embedded.buildPackages.binutils-unwrapped ]
+    ++ lib.optionals withArm [ pkgsCross.arm-embedded.buildPackages.binutils-unwrapped ]
+    ++ lib.optionals withCris [ pkgsCross.cris-embedded.buildPackages.binutils-unwrapped ]
+    ++ lib.optionals withI386 [ pkgsCross.i686-embedded.buildPackages.binutils-unwrapped ]
+    ++ lib.optionals withIa64 [ pkgsCross.ia64-embedded.buildPackages.binutils-unwrapped ]
+    ++ lib.optionals withM68k [ pkgsCross.m68k-embedded.buildPackages.binutils-unwrapped ]
+    ++ lib.optionals withMips [ pkgsCross.mips-linux-gnu.buildPackages.binutils-unwrapped ]
+    ++ lib.optionals withMips64 [ pkgsCross.mips64-embedded.buildPackages.binutils-unwrapped ]
     ++ lib.optionals withMsp430 [ pkgsCross.msp430.buildPackages.binutils-unwrapped ]
-    ++ lib.optionals withPowerpc [ pkgsCross.ppc-embedded.buildPackages.binutils ]
-    ++ lib.optionals withRiscv32 [ pkgsCross.riscv32-embedded.buildPackages.binutils ]
-    ++ lib.optionals withRiscv64 [ pkgsCross.riscv64-embedded.buildPackages.binutils ]
-    ++ lib.optionals withS390 [ pkgsCross.s390.buildPackages.binutils ];
+    ++ lib.optionals withPowerpc [ pkgsCross.ppc-embedded.buildPackages.binutils-unwrapped ]
+    ++ lib.optionals withPowerpc64 [ pkgsCross.ppc64-embedded.buildPackages.binutils-unwrapped ]
+    ++ lib.optionals withRiscv32 [ pkgsCross.riscv32-embedded.buildPackages.binutils-unwrapped ]
+    ++ lib.optionals withRiscv64 [ pkgsCross.riscv64-embedded.buildPackages.binutils-unwrapped ]
+    ++ lib.optionals withS390 [ pkgsCross.s390.buildPackages.binutils-unwrapped ]
+    ++ lib.optionals withSparc [ pkgsCross.sparc.buildPackages.binutils-unwrapped ]
+    ++ lib.optionals withSparc64 [ pkgsCross.sparc64.buildPackages.binutils-unwrapped ]
+    ++ lib.optionals withVax [ pkgsCross.vax.buildPackages.binutils-unwrapped ]
+    ;
+
   binutilsPath = lib.makeBinPath binutilsList;
 in
 buildPythonPackage rec {

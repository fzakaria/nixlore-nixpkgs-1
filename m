From: "Tethys Svensson" <freaken@freaken.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] Add mips and fix up the abi for arm
Date: Wed, 04 Sep 2024 14:42:48 +0000
Message-ID: <339556.patch.1f6b20cd3bfe@nixpkgs.nixlore.dev>
In-Reply-To: <339556@nixpkgs.nixlore.dev>
References: <339556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339556/commits/1f6b20cd3bfe46242d5184f1289f72e5318283cb
X-GitHub-Login: TethysSvensson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pwntools/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pwntools/default.nix b/pkgs/development/python-modules/pwntools/default.nix
index b833ba7332be..04a025265a6f 100644
--- a/pkgs/development/python-modules/pwntools/default.nix
+++ b/pkgs/development/python-modules/pwntools/default.nix
@@ -34,6 +34,8 @@
   withArm ? withAllFeatures,
   withI386 ? withAllFeatures,
   withM68k ? withAllFeatures,
+  withMips ? withAllFeatures,
+  withMips64 ? withAllFeatures,
   withMsp430 ? withAllFeatures,
   withPowerpc ? withAllFeatures,
   withRiscv32 ? withAllFeatures,
@@ -47,9 +49,11 @@ let
     lib.optionals withAarch64 [ pkgsCross.aarch64-embedded.buildPackages.binutils ]
     ++ lib.optionals withAvr [ pkgsCross.avr.buildPackages.binutils ]
     ++ lib.optionals withAmd64 [ pkgsCross.x86_64-embedded.buildPackages.binutils ]
-    ++ lib.optionals withArm [ pkgsCross.armhf-embedded.buildPackages.binutils ]
+    ++ lib.optionals withArm [ pkgsCross.arm-embedded.buildPackages.binutils ]
     ++ lib.optionals withI386 [ pkgsCross.i686-embedded.buildPackages.binutils ]
     ++ lib.optionals withM68k [ pkgsCross.m68k.buildPackages.binutils ]
+    ++ lib.optionals withMips [ pkgsCross.mips-embedded.buildPackages.binutils ]
+    ++ lib.optionals withMips64 [ pkgsCross.mips64-embedded.buildPackages.binutils ]
     ++ lib.optionals withMsp430 [ pkgsCross.msp430.buildPackages.binutils-unwrapped ]
     ++ lib.optionals withPowerpc [ pkgsCross.ppc-embedded.buildPackages.binutils ]
     ++ lib.optionals withRiscv32 [ pkgsCross.riscv32-embedded.buildPackages.binutils ]

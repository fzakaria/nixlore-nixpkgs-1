From: "Tethys Svensson" <freaken@freaken.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] Add support for more assemblers in pwntools
Date: Wed, 04 Sep 2024 14:42:46 +0000
Message-ID: <339556.patch.b8a32b0ca27b@nixpkgs.nixlore.dev>
In-Reply-To: <339556@nixpkgs.nixlore.dev>
References: <339556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339556/commits/b8a32b0ca27be948eabb327d854bedb905ad38fe
X-GitHub-Login: TethysSvensson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pwntools/default.nix       | 31 ++++++++++++++++++-
 pkgs/top-level/all-packages.nix               |  2 ++
 pkgs/top-level/python-packages.nix            | 15 +++++++++
 3 files changed, 47 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pwntools/default.nix b/pkgs/development/python-modules/pwntools/default.nix
index 390c65120854..2b161c97ae84 100644
--- a/pkgs/development/python-modules/pwntools/default.nix
+++ b/pkgs/development/python-modules/pwntools/default.nix
@@ -26,10 +26,35 @@
   unix-ar,
   zstandard,
   installShellFiles,
+  pkgsCross,
+  withAarch64 ? false,
+  withAvr ? false,
+  withAmd64 ? false,
+  withArm ? false,
+  withI386 ? false,
+  withM68k ? false,
+  withMsp430 ? false,
+  withPowerpc ? false,
+  withRiscv32 ? false,
+  withRiscv64 ? false,
+  withS390 ? false,
 }:
 
 let
   debuggerName = lib.strings.getName debugger;
+  binutilsList =
+    lib.optionals withAarch64 [ pkgsCross.aarch64-embedded.buildPackages.binutils ]
+    ++ lib.optionals withAvr [ pkgsCross.avr.buildPackages.binutils ]
+    ++ lib.optionals withAmd64 [ pkgsCross.x86_64-embedded.buildPackages.binutils ]
+    ++ lib.optionals withArm [ pkgsCross.armhf-embedded.buildPackages.binutils ]
+    ++ lib.optionals withI386 [ pkgsCross.i686-embedded.buildPackages.binutils ]
+    ++ lib.optionals withM68k [ pkgsCross.m68k.buildPackages.binutils ]
+    ++ lib.optionals withMsp430 [ pkgsCross.msp430.buildPackages.binutils-unwrapped ]
+    ++ lib.optionals withPowerpc [ pkgsCross.ppc-embedded.buildPackages.binutils ]
+    ++ lib.optionals withRiscv32 [ pkgsCross.riscv32-embedded.buildPackages.binutils ]
+    ++ lib.optionals withRiscv64 [ pkgsCross.riscv64-embedded.buildPackages.binutils ]
+    ++ lib.optionals withS390 [ pkgsCross.s390.buildPackages.binutils ];
+  binutilsPath = lib.makeBinPath binutilsList;
 in
 buildPythonPackage rec {
   pname = "pwntools";
@@ -45,6 +70,10 @@ buildPythonPackage rec {
     # Upstream hardcoded the check for the command `gdb-multiarch`;
     # Forcefully use the provided debugger, as `gdb` (hence `pwndbg`) is built with multiarch in `nixpkgs`.
     sed -i 's/gdb-multiarch/${debuggerName}/' pwnlib/gdb.py
+
+    # Make sure the binutils paths are searched by the assembler
+    substituteInPlace pwnlib/asm.py \
+      --replace "environ['PATH']" "(environ['PATH'] + os.pathsep + '${binutilsPath}').strip(os.pathsep)"
   '';
 
   nativeBuildInputs = [ installShellFiles ];
@@ -74,7 +103,7 @@ buildPythonPackage rec {
     unicorn
     unix-ar
     zstandard
-  ];
+  ] ++ binutilsList;
 
   doCheck = false; # no setuptools tests for the package
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index adfbdf2cd206..5125bb67fff5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -38635,6 +38635,8 @@ with pkgs;
 
   pwntools = with python3Packages; toPythonApplication pwntools;
 
+  pwntools-full = with python3Packages; toPythonApplication pwntools-full;
+
   putty = callPackage ../applications/networking/remote/putty {
     gtk3 = if stdenv.isDarwin then gtk3-x11 else gtk3;
   };
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2dad059a3965..a7b7a989e056 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10690,6 +10690,21 @@ self: super: with self; {
     debugger = pkgs.gdb;
   };
 
+  pwntools-full = callPackage ../development/python-modules/pwntools {
+    debugger = pkgs.gdb;
+    withAarch64 = true;
+    withAvr = true;
+    withAmd64 = true;
+    withArm = true;
+    withI386 = true;
+    withM68k = true;
+    withMsp430 = true;
+    withPowerpc = true;
+    withRiscv32 = true;
+    withRiscv64 = true;
+    withS390 = true;
+  };
+
   py-air-control = callPackage ../development/python-modules/py-air-control { };
 
   py-air-control-exporter = callPackage ../development/python-modules/py-air-control-exporter { };

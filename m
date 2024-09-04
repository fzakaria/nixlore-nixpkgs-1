From: "Tethys Svensson" <freaken@freaken.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] Add a withAllFeatures argument
Date: Wed, 04 Sep 2024 14:42:47 +0000
Message-ID: <339556.patch.e714bc16ef23@nixpkgs.nixlore.dev>
In-Reply-To: <339556@nixpkgs.nixlore.dev>
References: <339556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339556/commits/e714bc16ef23f9c537d7f3d984b72a5ad6a41853
X-GitHub-Login: TethysSvensson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pwntools/default.nix       | 23 ++++++++++---------
 pkgs/top-level/python-packages.nix            | 12 +---------
 2 files changed, 13 insertions(+), 22 deletions(-)

diff --git a/pkgs/development/python-modules/pwntools/default.nix b/pkgs/development/python-modules/pwntools/default.nix
index 2b161c97ae84..b833ba7332be 100644
--- a/pkgs/development/python-modules/pwntools/default.nix
+++ b/pkgs/development/python-modules/pwntools/default.nix
@@ -27,17 +27,18 @@
   zstandard,
   installShellFiles,
   pkgsCross,
-  withAarch64 ? false,
-  withAvr ? false,
-  withAmd64 ? false,
-  withArm ? false,
-  withI386 ? false,
-  withM68k ? false,
-  withMsp430 ? false,
-  withPowerpc ? false,
-  withRiscv32 ? false,
-  withRiscv64 ? false,
-  withS390 ? false,
+  withAllFeatures ? false,
+  withAarch64 ? withAllFeatures,
+  withAvr ? withAllFeatures,
+  withAmd64 ? withAllFeatures,
+  withArm ? withAllFeatures,
+  withI386 ? withAllFeatures,
+  withM68k ? withAllFeatures,
+  withMsp430 ? withAllFeatures,
+  withPowerpc ? withAllFeatures,
+  withRiscv32 ? withAllFeatures,
+  withRiscv64 ? withAllFeatures,
+  withS390 ? withAllFeatures,
 }:
 
 let
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a7b7a989e056..2fb50a2cbaf7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10692,17 +10692,7 @@ self: super: with self; {
 
   pwntools-full = callPackage ../development/python-modules/pwntools {
     debugger = pkgs.gdb;
-    withAarch64 = true;
-    withAvr = true;
-    withAmd64 = true;
-    withArm = true;
-    withI386 = true;
-    withM68k = true;
-    withMsp430 = true;
-    withPowerpc = true;
-    withRiscv32 = true;
-    withRiscv64 = true;
-    withS390 = true;
+    withAllFeatures = true;
   };
 
   py-air-control = callPackage ../development/python-modules/py-air-control { };

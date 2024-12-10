From: "Michael Jenny" <michael.jenny@projekt-und-partner.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/44] Enable full qemu emulation with TCG fallback when cross compiling images via make-disk-image
Date: Tue, 10 Dec 2024 14:18:07 +0000
Message-ID: <363935.patch.d1b8c0e883c0@nixpkgs.nixlore.dev>
In-Reply-To: <363935@nixpkgs.nixlore.dev>
References: <363935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363935/commits/d1b8c0e883c08412519ca310bb60e2331b15d25d
X-GitHub-Login: prinzdezibel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/make-disk-image.nix                 | 15 ++++++++--
 nixos/lib/qemu-common.nix                     |  2 +-
 pkgs/build-support/rust/hooks/default.nix     |  8 +++++-
 .../rust/hooks/maturin-build-hook.sh          |  1 +
 pkgs/build-support/vm/default.nix             | 28 +++++++++++++++++--
 pkgs/by-name/ma/maturin/package.nix           |  3 +-
 .../python-modules/rpds-py/default.nix        |  2 ++
 7 files changed, 50 insertions(+), 9 deletions(-)

diff --git a/nixos/lib/make-disk-image.nix b/nixos/lib/make-disk-image.nix
index 5efa4e51dc06..aed681e0540a 100644
--- a/nixos/lib/make-disk-image.nix
+++ b/nixos/lib/make-disk-image.nix
@@ -327,9 +327,11 @@ let format' = format; in let
       nixos-enter
       nix
       systemdMinimal
+      coreutils
+      findutils
+      util-linux
     ]
-    ++ lib.optional deterministic gptfdisk
-    ++ stdenv.initialPath);
+    ++ lib.optional deterministic gptfdisk);
 
   # I'm preserving the line below because I'm going to search for it across nixpkgs to consolidate
   # image building logic. The comment right below this now appears in 4 different places in nixpkgs :)
@@ -541,9 +543,16 @@ let format' = format; in let
     mkdir -p $out/nix-support
     echo "file ${format}-image $out/${filename}" >> $out/nix-support/hydra-build-products
   '';
+  
+  buildSystem = pkgs.stdenv.buildPlatform.system;
+  hostSystem = pkgs.stdenv.hostPlatform.system;
+  crossPkgs = if (hostSystem != buildSystem) then
+      import ../.. /*nixpkgs*/ { system = hostSystem; }
+    else
+      pkgs;
 
   buildImage = pkgs.vmTools.runInLinuxVM (
-    pkgs.runCommand name {
+    crossPkgs.runCommand name {
       preVM = prepareImage + lib.optionalString touchEFIVars createEFIVars;
       buildInputs = with pkgs; [ util-linux e2fsprogs dosfstools ];
       postVM = moveOrConvertImage + createHydraBuildProducts + postVM;
diff --git a/nixos/lib/qemu-common.nix b/nixos/lib/qemu-common.nix
index 30d2d095aa27..481dad8e1be6 100644
--- a/nixos/lib/qemu-common.nix
+++ b/nixos/lib/qemu-common.nix
@@ -30,7 +30,7 @@ rec {
       guestSystem = pkgs.stdenv.hostPlatform.system;
 
       linuxHostGuestMatrix = {
-        x86_64-linux = "${qemuPkg}/bin/qemu-kvm -cpu max";
+        x86_64-linux = "${qemuPkg}/bin/qemu-system-x86_64 -machine q35,accel=kvm:tcg -cpu max";
         armv7l-linux = "${qemuPkg}/bin/qemu-system-arm -machine virt,accel=kvm:tcg -cpu max";
         aarch64-linux = "${qemuPkg}/bin/qemu-system-aarch64 -machine virt,gic-version=max,accel=kvm:tcg -cpu max";
         powerpc64le-linux = "${qemuPkg}/bin/qemu-system-ppc64 -machine powernv";
diff --git a/pkgs/build-support/rust/hooks/default.nix b/pkgs/build-support/rust/hooks/default.nix
index 37d1b6686255..fd0455796b30 100644
--- a/pkgs/build-support/rust/hooks/default.nix
+++ b/pkgs/build-support/rust/hooks/default.nix
@@ -9,13 +9,17 @@
 , rust
 , rustc
 , stdenv
+, python3
 
 # This confusingly-named parameter indicates the *subdirectory of
 # `target/` from which to copy the build artifacts.  It is derived
 # from a stdenv platform (or a JSON file).
 , target ? stdenv.hostPlatform.rust.cargoShortTarget
 }:
-
+let
+ inherit (python3) pythonOnBuildForHost;
+ pythonInterpreter = pythonOnBuildForHost.interpreter;
+in
 {
   cargoBuildHook = callPackage ({ }:
     makeSetupHook {
@@ -76,6 +80,7 @@
       };
     } ./cargo-setup-hook.sh) {};
 
+
   maturinBuildHook = callPackage ({ pkgsHostTarget }:
     makeSetupHook {
       name = "maturin-build-hook.sh";
@@ -86,6 +91,7 @@
       ];
       substitutions = {
         inherit (rust.envVars) rustTargetPlatformSpec setEnv;
+        pythonInterpreter = builtins.elemAt (builtins.match "([0-9]+\.[0-9]+)\.*" python3.version) 0;
       };
     } ./maturin-build-hook.sh) {};
 
diff --git a/pkgs/build-support/rust/hooks/maturin-build-hook.sh b/pkgs/build-support/rust/hooks/maturin-build-hook.sh
index 2eab2124e70b..172104ee857a 100644
--- a/pkgs/build-support/rust/hooks/maturin-build-hook.sh
+++ b/pkgs/build-support/rust/hooks/maturin-build-hook.sh
@@ -14,6 +14,7 @@ maturinBuildHook() {
 
     local flagsArray=(
         "--jobs=$NIX_BUILD_CORES"
+        "--interpreter=@pythonInterpreter@"
         "--offline"
         "--target" "@rustTargetPlatformSpec@"
         "--manylinux" "off"
diff --git a/pkgs/build-support/vm/default.nix b/pkgs/build-support/vm/default.nix
index 1f4f8b35b663..ecd25fcc28df 100644
--- a/pkgs/build-support/vm/default.nix
+++ b/pkgs/build-support/vm/default.nix
@@ -16,7 +16,7 @@ in
 rec {
   qemu-common = import ../../../nixos/lib/qemu-common.nix { inherit lib pkgs; };
 
-  qemu = buildPackages.qemu_kvm;
+  qemu = buildPackages.qemu;
 
   modulesClosure = pkgs.makeModulesClosure {
     inherit kernel rootModules;
@@ -161,6 +161,27 @@ rec {
     ];
   };
 
+ # Switch standard build environment to target host platform
+ stage2Stdenv = 
+    let
+      buildSystem = pkgs.stdenv.buildPlatform.system;
+      hostSystem = pkgs.stdenv.hostPlatform.system;
+    in  if (buildSystem == hostSystem) then stdenv else 
+      let
+        targetArch = if ( hostSystem == "x86_64-linux") then  
+        "gnu64" else
+        "aarch64-multiplatform";
+      in 
+      pkgs.stdenv.override {
+         buildPlatform = pkgs.stdenv.hostPlatform;
+         cc = null;
+         preHook = "";
+         allowedRequisites = null;
+         initialPath = [pkgs.pkgsCross.${targetArch}.busybox];
+         shell = "${pkgs.pkgsCross.${targetArch}.bash}/bin/bash";
+         extraNativeBuildInputs = [];
+        }
+     ;
 
   stage2Init = writeScript "vm-run-stage2" ''
     #! ${bash}/bin/sh
@@ -178,8 +199,9 @@ rec {
     export PATH=/empty
     cd "$NIX_BUILD_TOP"
 
-    source $stdenv/setup
-
+    source ${stage2Stdenv}/setup
+    export stdenv=${stage2Stdenv}
+    
     if ! test -e /bin/sh; then
       ${coreutils}/bin/mkdir -p /bin
       ${coreutils}/bin/ln -s ${bash}/bin/sh /bin/sh
diff --git a/pkgs/by-name/ma/maturin/package.nix b/pkgs/by-name/ma/maturin/package.nix
index 482861c75067..43512ea1b91e 100644
--- a/pkgs/by-name/ma/maturin/package.nix
+++ b/pkgs/by-name/ma/maturin/package.nix
@@ -24,7 +24,8 @@ rustPlatform.buildRustPackage rec {
 
   cargoHash = "sha256-yLKt/Xml7ig6QG3T5Qn39tW7U5NIN1hSOaLiSRMiy5I=";
 
-  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
+
+  buildInputs = [python3] ++ lib.optionals stdenv.hostPlatform.isDarwin [
     darwin.apple_sdk.frameworks.Security
     libiconv
   ];
diff --git a/pkgs/development/python-modules/rpds-py/default.nix b/pkgs/development/python-modules/rpds-py/default.nix
index 3b6747759867..c5272d45004e 100644
--- a/pkgs/development/python-modules/rpds-py/default.nix
+++ b/pkgs/development/python-modules/rpds-py/default.nix
@@ -9,6 +9,7 @@
   rustc,
   rustPlatform,
   libiconv,
+  python3
 }:
 
 buildPythonPackage rec {
@@ -35,6 +36,7 @@ buildPythonPackage rec {
     rustPlatform.maturinBuildHook
     cargo
     rustc
+    python3
   ];
 
   buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ libiconv ];

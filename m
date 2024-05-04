From: "birkb" <birk@batchworks.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] linuxPackages.drbd: 9.2.8 -> 9.2.9 - 6.8 kernel support added - aligned to Nix standard build environment - test added - redundant installPhase and postFixup definitions removed
Date: Sat, 04 May 2024 11:17:00 +0000
Message-ID: <309022.patch.3d75926e8b6b@nixpkgs.nixlore.dev>
In-Reply-To: <309022@nixpkgs.nixlore.dev>
References: <309022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309022/commits/3d75926e8b6bf9bd925dd710bf19eb18d9310410
X-GitHub-Login: birkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: birkb <birk@batchworks.de>
---
 nixos/tests/all-tests.nix              |  1 +
 nixos/tests/drbd-driver.nix            | 19 +++++++++
 pkgs/os-specific/linux/drbd/driver.nix | 53 +++++++++-----------------
 3 files changed, 37 insertions(+), 36 deletions(-)
 create mode 100644 nixos/tests/drbd-driver.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index ba876fe31fc0..b0ab8c4a2c1a 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -266,6 +266,7 @@ in {
   dovecot = handleTest ./dovecot.nix {};
   drawterm = discoverTests (import ./drawterm.nix);
   drbd = handleTest ./drbd.nix {};
+  drbd-driver = handleTest ./drbd-driver.nix {};
   dublin-traceroute = handleTest ./dublin-traceroute.nix {};
   earlyoom = handleTestOn ["x86_64-linux"] ./earlyoom.nix {};
   early-mount-options = handleTest ./early-mount-options.nix {};
diff --git a/nixos/tests/drbd-driver.nix b/nixos/tests/drbd-driver.nix
new file mode 100644
index 000000000000..e7973ab5cacc
--- /dev/null
+++ b/nixos/tests/drbd-driver.nix
@@ -0,0 +1,19 @@
+import ./make-test-python.nix ({ lib, pkgs, ... }: {
+  name = "drbd-driver";
+  meta = with pkgs.lib.maintainers; {
+    maintainers = [ birkb ];
+  };
+
+  nodes = {
+    machine = { config, pkgs, ... }: {
+      boot.kernelModules = [ "drbd" ];
+      boot.extraModulePackages = with config.boot.kernelPackages; [ drbd ];
+      boot.kernelPackages = pkgs.linuxPackages;
+    };
+  };
+
+  testScript = ''
+    machine.start();
+    machine.succeed("modinfo drbd | grep --extended-regexp '^version:\s+${pkgs.linuxPackages.drbd.version}$'")
+  '';
+})
diff --git a/pkgs/os-specific/linux/drbd/driver.nix b/pkgs/os-specific/linux/drbd/driver.nix
index 106bcf71cd98..85bc2a4caf93 100644
--- a/pkgs/os-specific/linux/drbd/driver.nix
+++ b/pkgs/os-specific/linux/drbd/driver.nix
@@ -1,12 +1,12 @@
-{ stdenv, lib, fetchurl, kernel, flex, coccinelle, python3 }:
-
-stdenv.mkDerivation rec {
-  name = "drbd-${version}-${kernel.version}";
-  version = "9.2.8";
-
-  src = fetchurl {
-    url = "https://pkg.linbit.com//downloads/drbd/9/drbd-${version}.tar.gz";
-    hash = "sha256-LqK1lPucab7wKvcB4VKGdvBIq+K9XtuO2m0DP5XtK3M=";
+{ stdenv, lib, fetchurl, kernel, nixosTests, flex, coccinelle, python3 }:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "drbd";
+  version = "9.2.9";
+  
+   src = fetchurl {
+    url = "https://pkg.linbit.com//downloads/drbd/9/${finalAttrs.pname}-${finalAttrs.version}.tar.gz";
+    hash = "sha256-MLG0hGvAjjkNxhszbpnb8fkzWUQC1zPhkeOaU0V5x3g=";
   };
 
   hardeningDisable = [ "pic" ];
@@ -18,40 +18,22 @@ stdenv.mkDerivation rec {
     python3
   ];
 
-  makeFlags = [
+  makeFlags = kernel.makeFlags ++ [
     "KDIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
+    "KVER=${kernel.version}"
+    "INSTALL_MOD_PATH=${placeholder "out"}"
+    "M=$(sourceRoot)"
     "SPAAS=false"
   ];
 
-  # 6.4 and newer provide a in-tree version of the handshake module https://www.kernel.org/doc/html/v6.4/networking/tls-handshake.html
-  installPhase = ''
-    runHook preInstall
-    install -D drbd/drbd.ko -t $out/lib/modules/${kernel.modDirVersion}/kernel/drivers/block/drbd9
-    install -D drbd/drbd_transport_tcp.ko -t $out/lib/modules/${kernel.modDirVersion}/kernel/drivers/block/drbd9
-    install -D drbd/drbd_transport_lb-tcp.ko -t $out/lib/modules/${kernel.modDirVersion}/kernel/drivers/block/drbd9
-    install -D drbd/drbd_transport_rdma.ko -t $out/lib/modules/${kernel.modDirVersion}/kernel/drivers/block/drbd9
-    ${lib.optionalString (lib.versionOlder kernel.version "6.4") ''
-      install -D drbd/drbd-kernel-compat/handshake/handshake.ko -t $out/lib/modules/${kernel.modDirVersion}/kernel/drivers/block/drbd9
-    ''}
-    runHook postInstall
-  '';
-
+  installFlags = [ "INSTALL_MOD_PATH=${placeholder "out"}" ];
+  
   postPatch = ''
     patchShebangs .
     substituteInPlace Makefile --replace 'SHELL=/bin/bash' 'SHELL=${builtins.getEnv "SHELL"}'
   '';
 
-  # builder.pl had complained about the same file (drbd.ko.xz) provided by two different packages
-  # builder.pl also had complained about different permissions between the files from the two packages
-  # The compression is required because the kernel has the CONFIG_MODULE_COMPRESS_XZ option enabled
-  postFixup = ''
-    for ko in $out/lib/modules/${kernel.modDirVersion}/kernel/drivers/block/drbd9/*.ko; do
-      xz --compress -6 --threads=0 $ko
-      chmod 0444 $ko.xz
-    done
-  '';
-
-  enableParallelBuilding = true;
+  passthru.tests.drbd-driver = nixosTests.drbd-driver;
 
   meta = with lib; {
     homepage = "https://github.com/LINBIT/drbd";
@@ -63,6 +45,5 @@ stdenv.mkDerivation rec {
        DRBD is a software-based, shared-nothing, replicated storage solution
        mirroring the content of block devices (hard disks, partitions, logical volumes, and so on) between hosts.
     '';
-    broken = lib.versionAtLeast kernel.version "6.8"; # wait until next DRBD release for 6.8 support https://github.com/LINBIT/drbd/issues/87#issuecomment-2059323084
   };
-}
+})

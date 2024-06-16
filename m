From: "Zitrone" <nix@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] OVMF: rename to ovmf
Date: Sun, 16 Jun 2024 21:29:54 +0000
Message-ID: <320363.patch.1849eb72db63@nixpkgs.nixlore.dev>
In-Reply-To: <320363@nixpkgs.nixlore.dev>
References: <320363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320363/commits/1849eb72db63fe39c653ba329dcc4f3972bef12a
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../virtualization/OVMF/default.nix           | 196 ------------------
 .../ov/OVMF-cloud-hypervisor/package.nix      |   7 -
 .../ov/ovmf-cloud-hypervisor/package.nix      |   7 +
 pkgs/by-name/ov/ovmf/package.nix              | 196 ++++++++++++++++++
 pkgs/top-level/aliases.nix                    |   3 +
 pkgs/top-level/all-packages.nix               |   4 +-
 6 files changed, 208 insertions(+), 205 deletions(-)
 delete mode 100644 pkgs/applications/virtualization/OVMF/default.nix
 delete mode 100644 pkgs/by-name/ov/OVMF-cloud-hypervisor/package.nix
 create mode 100644 pkgs/by-name/ov/ovmf-cloud-hypervisor/package.nix
 create mode 100644 pkgs/by-name/ov/ovmf/package.nix

diff --git a/pkgs/applications/virtualization/OVMF/default.nix b/pkgs/applications/virtualization/OVMF/default.nix
deleted file mode 100644
index 60eaa6428d62..000000000000
--- a/pkgs/applications/virtualization/OVMF/default.nix
+++ /dev/null
@@ -1,196 +0,0 @@
-{ stdenv, nixosTests, lib, edk2, util-linux, nasm, acpica-tools, llvmPackages
-, fetchurl, python3, pexpect, xorriso, qemu, dosfstools, mtools
-, fdSize2MB ? false
-, fdSize4MB ? secureBoot
-, secureBoot ? false
-, systemManagementModeRequired ? secureBoot && stdenv.hostPlatform.isx86
-# Whether to create an nvram variables template
-# which includes the MSFT secure boot keys
-, msVarsTemplate ? false
-# When creating the nvram variables template with
-# the MSFT keys, we also must provide a certificate
-# to use as the PK and first KEK for the keystore.
-#
-# By default, we use Debian's cert. This default
-# should chnage to a NixOS cert once we have our
-# own secure boot signing infrastructure.
-#
-# Ignored if msVarsTemplate is false.
-, vendorPkKek ? "$NIX_BUILD_TOP/debian/PkKek-1-Debian.pem"
-, httpSupport ? false
-, tpmSupport ? false
-, tlsSupport ? false
-, debug ? false
-# Usually, this option is broken, do not use it except if you know what you are
-# doing.
-, sourceDebug ? false
-, projectDscPath ? {
-    i686 = "OvmfPkg/OvmfPkgIa32.dsc";
-    x86_64 = "OvmfPkg/OvmfPkgX64.dsc";
-    aarch64 = "ArmVirtPkg/ArmVirtQemu.dsc";
-    riscv64 = "OvmfPkg/RiscVVirt/RiscVVirtQemu.dsc";
-  }.${stdenv.hostPlatform.parsed.cpu.name}
-  or (throw "Unsupported OVMF `projectDscPath` on ${stdenv.hostPlatform.parsed.cpu.name}")
-, fwPrefix ? {
-    i686 = "OVMF";
-    x86_64 = "OVMF";
-    aarch64 = "AAVMF";
-    riscv64 = "RISCV_VIRT";
-  }.${stdenv.hostPlatform.parsed.cpu.name}
-  or (throw "Unsupported OVMF `fwPrefix` on ${stdenv.hostPlatform.parsed.cpu.name}")
-, metaPlatforms ? edk2.meta.platforms
-}:
-
-let
-
-  platformSpecific = {
-    i686.msVarsArgs = {
-      flavor = "OVMF";
-      archDir = "Ia32";
-    };
-    x86_64.msVarsArgs = {
-      flavor = "OVMF_4M";
-      archDir = "X64";
-    };
-    aarch64.msVarsArgs = {
-      flavor = "AAVMF";
-      archDir = "AARCH64";
-    };
-  };
-
-  cpuName = stdenv.hostPlatform.parsed.cpu.name;
-
-  inherit (platformSpecific.${cpuName}) msVarsArgs;
-
-  version = lib.getVersion edk2;
-
-  OvmfPkKek1AppPrefix = "4e32566d-8e9e-4f52-81d3-5bb9715f9727";
-
-  debian-edk-src = fetchurl {
-    url = "http://deb.debian.org/debian/pool/main/e/edk2/edk2_2023.11-5.debian.tar.xz";
-    sha256 = "1yxlab4md30pxvjadr6b4xn6cyfw0c292q63pyfv4vylvhsb24g4";
-  };
-
-  buildPrefix = "Build/*/*";
-
-in
-
-assert platformSpecific ? ${cpuName};
-assert msVarsTemplate -> fdSize4MB;
-assert msVarsTemplate -> platformSpecific.${cpuName} ? msVarsArgs;
-
-edk2.mkDerivation projectDscPath (finalAttrs: {
-  pname = "OVMF";
-  inherit version;
-
-  outputs = [ "out" "fd" ];
-
-  nativeBuildInputs = [ util-linux nasm acpica-tools ]
-    ++ lib.optionals stdenv.cc.isClang [ llvmPackages.bintools llvmPackages.llvm ]
-    ++ lib.optionals msVarsTemplate [ python3 pexpect xorriso qemu dosfstools mtools ];
-  strictDeps = true;
-
-  hardeningDisable = [ "format" "stackprotector" "pic" "fortify" ];
-
-  buildFlags =
-    # IPv6 has no reason to be disabled.
-    [ "-D NETWORK_IP6_ENABLE=TRUE" ]
-    ++ lib.optionals debug [ "-D DEBUG_ON_SERIAL_PORT=TRUE" ]
-    ++ lib.optionals sourceDebug [ "-D SOURCE_DEBUG_ENABLE=TRUE" ]
-    ++ lib.optionals secureBoot [ "-D SECURE_BOOT_ENABLE=TRUE" ]
-    ++ lib.optionals systemManagementModeRequired [ "-D SMM_REQUIRE=TRUE" ]
-    ++ lib.optionals fdSize2MB ["-D FD_SIZE_2MB"]
-    ++ lib.optionals fdSize4MB ["-D FD_SIZE_4MB"]
-    ++ lib.optionals httpSupport [ "-D NETWORK_HTTP_ENABLE=TRUE" "-D NETWORK_HTTP_BOOT_ENABLE=TRUE" ]
-    ++ lib.optionals tlsSupport [ "-D NETWORK_TLS_ENABLE=TRUE" ]
-    ++ lib.optionals tpmSupport [ "-D TPM_ENABLE" "-D TPM2_ENABLE" "-D TPM2_CONFIG_ENABLE"];
-
-  buildConfig = if debug then "DEBUG" else "RELEASE";
-  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isClang "-Qunused-arguments";
-
-  env.PYTHON_COMMAND = "python3";
-
-  postUnpack = lib.optionalDrvAttr msVarsTemplate ''
-    unpackFile ${debian-edk-src}
-  '';
-
-  postConfigure = lib.optionalDrvAttr msVarsTemplate ''
-    tr -d '\n' < ${vendorPkKek} | sed \
-      -e 's/.*-----BEGIN CERTIFICATE-----/${OvmfPkKek1AppPrefix}:/' \
-      -e 's/-----END CERTIFICATE-----//' > vendor-cert-string
-    export PYTHONPATH=$NIX_BUILD_TOP/debian/python:$PYTHONPATH
-  '';
-
-  postBuild = lib.optionalString stdenv.hostPlatform.isAarch ''
-    (
-    cd ${buildPrefix}/FV
-    cp QEMU_EFI.fd ${fwPrefix}_CODE.fd
-    cp QEMU_VARS.fd ${fwPrefix}_VARS.fd
-
-    # QEMU expects 64MiB CODE and VARS files on ARM/AARCH64 architectures
-    # Truncate the firmware files to the expected size
-    truncate -s 64M ${fwPrefix}_CODE.fd
-    truncate -s 64M ${fwPrefix}_VARS.fd
-    )
-  '' + lib.optionalString stdenv.hostPlatform.isRiscV ''
-    truncate -s 32M ${buildPrefix}/FV/${fwPrefix}_CODE.fd
-    truncate -s 32M ${buildPrefix}/FV/${fwPrefix}_VARS.fd
-  '' + lib.optionalString msVarsTemplate ''
-    (
-    cd ${buildPrefix}
-    python3 $NIX_BUILD_TOP/debian/edk2-vars-generator.py \
-      --flavor ${msVarsArgs.flavor} \
-      --enrolldefaultkeys ${msVarsArgs.archDir}/EnrollDefaultKeys.efi \
-      --shell ${msVarsArgs.archDir}/Shell.efi \
-      --code FV/${fwPrefix}_CODE.fd \
-      --vars-template FV/${fwPrefix}_VARS.fd \
-      --certificate `< $NIX_BUILD_TOP/$sourceRoot/vendor-cert-string` \
-      --out-file FV/${fwPrefix}_VARS.ms.fd
-    )
-  '';
-
-  # TODO: Usage of -bios OVMF.fd is discouraged: https://lists.katacontainers.io/pipermail/kata-dev/2021-January/001650.html
-  # We should remove the isx86-specifc block here once we're ready to update nixpkgs to stop using that and update the
-  # release notes accordingly.
-  postInstall = ''
-    mkdir -vp $fd/FV
-  '' + lib.optionalString (builtins.elem fwPrefix [
-    "OVMF" "AAVMF" "RISCV_VIRT"
-  ]) ''
-    mv -v $out/FV/${fwPrefix}_{CODE,VARS}.fd $fd/FV
-  '' + lib.optionalString stdenv.hostPlatform.isx86 ''
-    mv -v $out/FV/${fwPrefix}.fd $fd/FV
-  '' + lib.optionalString msVarsTemplate ''
-    mv -v $out/FV/${fwPrefix}_VARS.ms.fd $fd/FV
-    ln -sv $fd/FV/${fwPrefix}_CODE{,.ms}.fd
-  '' + lib.optionalString stdenv.hostPlatform.isAarch ''
-    mv -v $out/FV/QEMU_{EFI,VARS}.fd $fd/FV
-    # Add symlinks for Fedora dir layout: https://src.fedoraproject.org/cgit/rpms/edk2.git/tree/edk2.spec
-    mkdir -vp $fd/AAVMF
-    ln -s $fd/FV/AAVMF_CODE.fd $fd/AAVMF/QEMU_EFI-pflash.raw
-    ln -s $fd/FV/AAVMF_VARS.fd $fd/AAVMF/vars-template-pflash.raw
-  '';
-
-  dontPatchELF = true;
-
-  passthru =
-  let
-    prefix = "${finalAttrs.finalPackage.fd}/FV/${fwPrefix}";
-  in {
-    firmware  = "${prefix}_CODE.fd";
-    variables = "${prefix}_VARS.fd";
-    # This will test the EFI firmware for the host platform as part of the NixOS Tests setup.
-    tests.basic-systemd-boot = nixosTests.systemd-boot.basic;
-    tests.secureBoot-systemd-boot = nixosTests.systemd-boot.secureBoot;
-    inherit secureBoot systemManagementModeRequired;
-  };
-
-  meta = {
-    description = "Sample UEFI firmware for QEMU and KVM";
-    homepage = "https://github.com/tianocore/tianocore.github.io/wiki/OVMF";
-    license = lib.licenses.bsd2;
-    platforms = metaPlatforms;
-    maintainers = with lib.maintainers; [ adamcstephens raitobezarius ];
-    broken = stdenv.isDarwin;
-  };
-})
diff --git a/pkgs/by-name/ov/OVMF-cloud-hypervisor/package.nix b/pkgs/by-name/ov/OVMF-cloud-hypervisor/package.nix
deleted file mode 100644
index 4369b083cedf..000000000000
--- a/pkgs/by-name/ov/OVMF-cloud-hypervisor/package.nix
+++ /dev/null
@@ -1,7 +0,0 @@
-{ lib, OVMF }:
-
-OVMF.override {
-  projectDscPath = "OvmfPkg/CloudHv/CloudHvX64.dsc";
-  fwPrefix = "CLOUDHV";
-  metaPlatforms = builtins.filter (lib.hasPrefix "x86_64-") OVMF.meta.platforms;
-}
diff --git a/pkgs/by-name/ov/ovmf-cloud-hypervisor/package.nix b/pkgs/by-name/ov/ovmf-cloud-hypervisor/package.nix
new file mode 100644
index 000000000000..603c492ef403
--- /dev/null
+++ b/pkgs/by-name/ov/ovmf-cloud-hypervisor/package.nix
@@ -0,0 +1,7 @@
+{ lib, ovmf }:
+
+ovmf.override {
+  projectDscPath = "OvmfPkg/CloudHv/CloudHvX64.dsc";
+  fwPrefix = "CLOUDHV";
+  metaPlatforms = builtins.filter (lib.hasPrefix "x86_64-") ovmf.meta.platforms;
+}
diff --git a/pkgs/by-name/ov/ovmf/package.nix b/pkgs/by-name/ov/ovmf/package.nix
new file mode 100644
index 000000000000..b760991aa216
--- /dev/null
+++ b/pkgs/by-name/ov/ovmf/package.nix
@@ -0,0 +1,196 @@
+{ stdenv, nixosTests, lib, edk2, util-linux, nasm, acpica-tools, llvmPackages
+, fetchurl, python3, pexpect, xorriso, qemu, dosfstools, mtools
+, fdSize2MB ? false
+, fdSize4MB ? secureBoot
+, secureBoot ? false
+, systemManagementModeRequired ? secureBoot && stdenv.hostPlatform.isx86
+# Whether to create an nvram variables template
+# which includes the MSFT secure boot keys
+, msVarsTemplate ? false
+# When creating the nvram variables template with
+# the MSFT keys, we also must provide a certificate
+# to use as the PK and first KEK for the keystore.
+#
+# By default, we use Debian's cert. This default
+# should chnage to a NixOS cert once we have our
+# own secure boot signing infrastructure.
+#
+# Ignored if msVarsTemplate is false.
+, vendorPkKek ? "$NIX_BUILD_TOP/debian/PkKek-1-Debian.pem"
+, httpSupport ? false
+, tpmSupport ? false
+, tlsSupport ? false
+, debug ? false
+# Usually, this option is broken, do not use it except if you know what you are
+# doing.
+, sourceDebug ? false
+, projectDscPath ? {
+    i686 = "OvmfPkg/OvmfPkgIa32.dsc";
+    x86_64 = "OvmfPkg/OvmfPkgX64.dsc";
+    aarch64 = "ArmVirtPkg/ArmVirtQemu.dsc";
+    riscv64 = "OvmfPkg/RiscVVirt/RiscVVirtQemu.dsc";
+  }.${stdenv.hostPlatform.parsed.cpu.name}
+  or (throw "Unsupported OVMF `projectDscPath` on ${stdenv.hostPlatform.parsed.cpu.name}")
+, fwPrefix ? {
+    i686 = "OVMF";
+    x86_64 = "OVMF";
+    aarch64 = "AAVMF";
+    riscv64 = "RISCV_VIRT";
+  }.${stdenv.hostPlatform.parsed.cpu.name}
+  or (throw "Unsupported OVMF `fwPrefix` on ${stdenv.hostPlatform.parsed.cpu.name}")
+, metaPlatforms ? edk2.meta.platforms
+}:
+
+let
+
+  platformSpecific = {
+    i686.msVarsArgs = {
+      flavor = "OVMF";
+      archDir = "Ia32";
+    };
+    x86_64.msVarsArgs = {
+      flavor = "OVMF_4M";
+      archDir = "X64";
+    };
+    aarch64.msVarsArgs = {
+      flavor = "AAVMF";
+      archDir = "AARCH64";
+    };
+  };
+
+  cpuName = stdenv.hostPlatform.parsed.cpu.name;
+
+  inherit (platformSpecific.${cpuName}) msVarsArgs;
+
+  version = lib.getVersion edk2;
+
+  OvmfPkKek1AppPrefix = "4e32566d-8e9e-4f52-81d3-5bb9715f9727";
+
+  debian-edk-src = fetchurl {
+    url = "http://deb.debian.org/debian/pool/main/e/edk2/edk2_2023.11-5.debian.tar.xz";
+    sha256 = "1yxlab4md30pxvjadr6b4xn6cyfw0c292q63pyfv4vylvhsb24g4";
+  };
+
+  buildPrefix = "Build/*/*";
+
+in
+
+assert platformSpecific ? ${cpuName};
+assert msVarsTemplate -> fdSize4MB;
+assert msVarsTemplate -> platformSpecific.${cpuName} ? msVarsArgs;
+
+edk2.mkDerivation projectDscPath (finalAttrs: {
+  pname = "ovmf";
+  inherit version;
+
+  outputs = [ "out" "fd" ];
+
+  nativeBuildInputs = [ util-linux nasm acpica-tools ]
+    ++ lib.optionals stdenv.cc.isClang [ llvmPackages.bintools llvmPackages.llvm ]
+    ++ lib.optionals msVarsTemplate [ python3 pexpect xorriso qemu dosfstools mtools ];
+  strictDeps = true;
+
+  hardeningDisable = [ "format" "stackprotector" "pic" "fortify" ];
+
+  buildFlags =
+    # IPv6 has no reason to be disabled.
+    [ "-D NETWORK_IP6_ENABLE=TRUE" ]
+    ++ lib.optionals debug [ "-D DEBUG_ON_SERIAL_PORT=TRUE" ]
+    ++ lib.optionals sourceDebug [ "-D SOURCE_DEBUG_ENABLE=TRUE" ]
+    ++ lib.optionals secureBoot [ "-D SECURE_BOOT_ENABLE=TRUE" ]
+    ++ lib.optionals systemManagementModeRequired [ "-D SMM_REQUIRE=TRUE" ]
+    ++ lib.optionals fdSize2MB ["-D FD_SIZE_2MB"]
+    ++ lib.optionals fdSize4MB ["-D FD_SIZE_4MB"]
+    ++ lib.optionals httpSupport [ "-D NETWORK_HTTP_ENABLE=TRUE" "-D NETWORK_HTTP_BOOT_ENABLE=TRUE" ]
+    ++ lib.optionals tlsSupport [ "-D NETWORK_TLS_ENABLE=TRUE" ]
+    ++ lib.optionals tpmSupport [ "-D TPM_ENABLE" "-D TPM2_ENABLE" "-D TPM2_CONFIG_ENABLE"];
+
+  buildConfig = if debug then "DEBUG" else "RELEASE";
+  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isClang "-Qunused-arguments";
+
+  env.PYTHON_COMMAND = "python3";
+
+  postUnpack = lib.optionalDrvAttr msVarsTemplate ''
+    unpackFile ${debian-edk-src}
+  '';
+
+  postConfigure = lib.optionalDrvAttr msVarsTemplate ''
+    tr -d '\n' < ${vendorPkKek} | sed \
+      -e 's/.*-----BEGIN CERTIFICATE-----/${OvmfPkKek1AppPrefix}:/' \
+      -e 's/-----END CERTIFICATE-----//' > vendor-cert-string
+    export PYTHONPATH=$NIX_BUILD_TOP/debian/python:$PYTHONPATH
+  '';
+
+  postBuild = lib.optionalString stdenv.hostPlatform.isAarch ''
+    (
+    cd ${buildPrefix}/FV
+    cp QEMU_EFI.fd ${fwPrefix}_CODE.fd
+    cp QEMU_VARS.fd ${fwPrefix}_VARS.fd
+
+    # QEMU expects 64MiB CODE and VARS files on ARM/AARCH64 architectures
+    # Truncate the firmware files to the expected size
+    truncate -s 64M ${fwPrefix}_CODE.fd
+    truncate -s 64M ${fwPrefix}_VARS.fd
+    )
+  '' + lib.optionalString stdenv.hostPlatform.isRiscV ''
+    truncate -s 32M ${buildPrefix}/FV/${fwPrefix}_CODE.fd
+    truncate -s 32M ${buildPrefix}/FV/${fwPrefix}_VARS.fd
+  '' + lib.optionalString msVarsTemplate ''
+    (
+    cd ${buildPrefix}
+    python3 $NIX_BUILD_TOP/debian/edk2-vars-generator.py \
+      --flavor ${msVarsArgs.flavor} \
+      --enrolldefaultkeys ${msVarsArgs.archDir}/EnrollDefaultKeys.efi \
+      --shell ${msVarsArgs.archDir}/Shell.efi \
+      --code FV/${fwPrefix}_CODE.fd \
+      --vars-template FV/${fwPrefix}_VARS.fd \
+      --certificate `< $NIX_BUILD_TOP/$sourceRoot/vendor-cert-string` \
+      --out-file FV/${fwPrefix}_VARS.ms.fd
+    )
+  '';
+
+  # TODO: Usage of -bios OVMF.fd is discouraged: https://lists.katacontainers.io/pipermail/kata-dev/2021-January/001650.html
+  # We should remove the isx86-specifc block here once we're ready to update nixpkgs to stop using that and update the
+  # release notes accordingly.
+  postInstall = ''
+    mkdir -vp $fd/FV
+  '' + lib.optionalString (builtins.elem fwPrefix [
+    "OVMF" "AAVMF" "RISCV_VIRT"
+  ]) ''
+    mv -v $out/FV/${fwPrefix}_{CODE,VARS}.fd $fd/FV
+  '' + lib.optionalString stdenv.hostPlatform.isx86 ''
+    mv -v $out/FV/${fwPrefix}.fd $fd/FV
+  '' + lib.optionalString msVarsTemplate ''
+    mv -v $out/FV/${fwPrefix}_VARS.ms.fd $fd/FV
+    ln -sv $fd/FV/${fwPrefix}_CODE{,.ms}.fd
+  '' + lib.optionalString stdenv.hostPlatform.isAarch ''
+    mv -v $out/FV/QEMU_{EFI,VARS}.fd $fd/FV
+    # Add symlinks for Fedora dir layout: https://src.fedoraproject.org/cgit/rpms/edk2.git/tree/edk2.spec
+    mkdir -vp $fd/AAVMF
+    ln -s $fd/FV/AAVMF_CODE.fd $fd/AAVMF/QEMU_EFI-pflash.raw
+    ln -s $fd/FV/AAVMF_VARS.fd $fd/AAVMF/vars-template-pflash.raw
+  '';
+
+  dontPatchELF = true;
+
+  passthru =
+  let
+    prefix = "${finalAttrs.finalPackage.fd}/FV/${fwPrefix}";
+  in {
+    firmware  = "${prefix}_CODE.fd";
+    variables = "${prefix}_VARS.fd";
+    # This will test the EFI firmware for the host platform as part of the NixOS Tests setup.
+    tests.basic-systemd-boot = nixosTests.systemd-boot.basic;
+    tests.secureBoot-systemd-boot = nixosTests.systemd-boot.secureBoot;
+    inherit secureBoot systemManagementModeRequired;
+  };
+
+  meta = {
+    description = "Sample UEFI firmware for QEMU and KVM";
+    homepage = "https://github.com/tianocore/tianocore.github.io/wiki/OVMF";
+    license = lib.licenses.bsd2;
+    platforms = metaPlatforms;
+    maintainers = with lib.maintainers; [ adamcstephens raitobezarius ];
+    broken = stdenv.isDarwin;
+  };
+})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index d7cf6ef30692..2a9549a24b4e 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -979,6 +979,9 @@ mapAliases ({
   onlyoffice-bin_7_5 = throw "onlyoffice-bin_7_5 has been renamed to onlyoffice-bin_latest (and updated from 7.5.x)"; # Added 2024-02-05
   oroborus = throw "oroborus was removed, because it was abandoned years ago."; #Added 2023-09-10
   osxfuse = macfuse-stubs; # Added 2021-03-20
+  OVMF = ovmf; # Added 2024-06-12
+  OVMFFull = ovmfFull; # Added 2024-06-12
+  OVMF-cloud-hypervisor = ovmf-cloud-hypervisor; # Added 2024-06-12
   oxen = throw "'oxen' has been removed, because it was broken, outdated and unmaintained"; # Added 2023-12-09
 
   ### P ###
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d12ff3f330ba..de29ae47423e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26223,10 +26223,10 @@ with pkgs;
 
   rust-hypervisor-firmware = callPackage ../applications/virtualization/rust-hypervisor-firmware { };
 
-  OVMF = callPackage ../applications/virtualization/OVMF {
+  ovmf = callPackage ../by-name/ov/ovmf/package.nix {
     inherit (python3Packages) pexpect;
   };
-  OVMFFull = callPackage ../applications/virtualization/OVMF {
+  ovmfFull = callPackage ../by-name/ov/ovmf/package.nix {
     inherit (python3Packages) pexpect;
     secureBoot = true;
     httpSupport = true;

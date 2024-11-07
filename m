From: "Bart van der Braak" <bart@vanderbraak.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] linuxPackages.yt6801: init at 1.0.29
Date: Thu, 07 Nov 2024 23:01:40 +0000
Message-ID: <354347.patch.45a62f72a841@nixpkgs.nixlore.dev>
In-Reply-To: <354347@nixpkgs.nixlore.dev>
References: <354347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354347/commits/45a62f72a84155dd2594f625f66b75865482a1b9
X-GitHub-Login: bartvdbraak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Initial version for building and installing an out of tree kernel module for a Motorcomm yt6801 network interface
---
 pkgs/os-specific/linux/yt6801/default.nix | 44 +++++++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/os-specific/linux/yt6801/default.nix

diff --git a/pkgs/os-specific/linux/yt6801/default.nix b/pkgs/os-specific/linux/yt6801/default.nix
new file mode 100644
index 000000000000..718af5ddb417
--- /dev/null
+++ b/pkgs/os-specific/linux/yt6801/default.nix
@@ -0,0 +1,44 @@
+{ kernel, stdenv, lib, fetchzip, bc }:
+
+stdenv.mkDerivation rec {
+  pname = "yt6801";
+  version = "1.0.29";
+
+  src = fetchzip {
+    url = "https://www.motor-comm.com/Public/Uploads/uploadfile/files/20240812/yt6801-linux-driver-1.0.29.zip";
+    sha256 = "sha256-oz6CeOUN6QWKXxe3WUZljhGDTFArsknjzBuQ4IchGeU=";
+  };
+
+  hardeningDisable = [ "pic" "format" ];
+  KERNELDIR = "${kernel.dev}/lib/modules/${kernel.modDirVersion}";
+  nativeBuildInputs = [ bc ] ++ kernel.moduleBuildDependencies;
+
+  configurePhase = "true";
+
+  buildFlags = [ "modules" ];
+
+  makeFlags = [
+    "ARCH=${stdenv.hostPlatform.linuxArch}"
+    "KSRC_BASE=${KERNELDIR}"
+    "KSRC=${KERNELDIR}/build"
+    "KDST=kernel/drivers/net/ethernet/motorcomm"
+    "INSTALL_MOD_PATH=${placeholder "out"}"
+  ] ++ lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
+    "CROSS_COMPILE=${stdenv.cc.targetPrefix}"
+  ];
+
+  installPhase = ''
+    mkdir -p $out/lib/modules/${kernel.modDirVersion}/kernel/drivers/net/ethernet/motorcomm
+    find . -name "*.ko" -exec cp {} $out/lib/modules/${kernel.modDirVersion}/kernel/drivers/net/ethernet/motorcomm/ \;
+  '';
+
+  enableParallelBuilding = true;
+
+  meta = with lib; {
+    description = "Motorcomm yt6801 Network Interface Card driver";
+    homepage = "https://www.motor-comm.com/product/ethernet-control-chip";
+    license = with licenses; [ gpl2Plus gpl2Only ];
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ bartvdbraak ];
+  };
+}

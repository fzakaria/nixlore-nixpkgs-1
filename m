From: "hmelder" <service@hugomelder.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] Initial MWEcoCapture support
Date: Sun, 21 Jan 2024 19:39:03 +0000
Message-ID: <282675.patch.6420ab78fc93@nixpkgs.nixlore.dev>
In-Reply-To: <282675@nixpkgs.nixlore.dev>
References: <282675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282675/commits/6420ab78fc934fdede228a603a91c056cea07cb9
X-GitHub-Login: hmelder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../hardware/video/capture/mwecocapture.nix   | 59 +++++++++++++++++++
 nixos/modules/module-list.nix                 |  1 +
 .../linux/mwecocapture/default.nix            | 57 ++++++++++++++++++
 pkgs/top-level/linux-kernels.nix              |  2 +
 4 files changed, 119 insertions(+)
 create mode 100644 nixos/modules/hardware/video/capture/mwecocapture.nix
 create mode 100644 pkgs/os-specific/linux/mwecocapture/default.nix

diff --git a/nixos/modules/hardware/video/capture/mwecocapture.nix b/nixos/modules/hardware/video/capture/mwecocapture.nix
new file mode 100644
index 000000000000..123d96f4aea3
--- /dev/null
+++ b/nixos/modules/hardware/video/capture/mwecocapture.nix
@@ -0,0 +1,59 @@
+{ config, lib, ... }:
+
+with lib;
+
+let
+
+  cfg = config.hardware.mwEcoCapture;
+
+  kernelPackages = config.boot.kernelPackages;
+
+in
+
+{
+
+  options.hardware.mwEcoCapture.enable = mkEnableOption (lib.mdDoc "Magewell Eco Capture family kernel module");
+
+  config = mkIf cfg.enable {
+
+    boot.kernelModules = [ "MWEcoCapture" ];
+
+    environment.systemPackages = [ kernelPackages.mwecocapture ];
+
+    boot.extraModulePackages = [ kernelPackages.mwecocapture ];
+
+    boot.extraModprobeConfig = ''
+      # Set the png picture to be displayed when no input signal is detected.
+      options MWEcoCapture nosignal_file=${kernelPackages.mwecocapture}/res/NoSignal.png
+
+      # Set the png picture to be displayed when an unsupported input signal is detected.
+      options MWEcoCapture unsupported_file=${kernelPackages.mwecocapture}/res/Unsupported.png
+
+      # Set the png picture to be displayed when an loking input signal is detected.
+      options MWEcoCapture locking_file=${kernelPackages.mwecocapture}/res/Locking.png
+	  
+	  # Set the png picture to be displayed when the bandwidth is limited.
+	  options MWEcoCapture limited_bandwidth_file=${kernelPackages.mwecocapture}/res/LimitedBandwidth.png
+ 
+      # Message signaled interrupts switch
+      #options MWEcoCapture disable_msi=0
+
+      # Set the debug level
+      #options MWEcoCapture debug_level=0
+
+      # Min frame interval for VIDIOC_ENUM_FRAMEINTERVALS (default: 166666(100ns))
+      #options MWEcoCapture enum_frameinterval_min=166666
+
+      # VIDIOC_ENUM_FRAMESIZES type (1: DISCRETE; 2: STEPWISE; otherwise: CONTINUOUS )
+      #options MWEcoCapture enum_framesizes_type=0
+
+      # Enable raw mode of video for V4L2
+      #options MWEcoCapture enable_raw_mode=0
+
+      # Parameters for internal usage
+      #options MWEcoCapture internal_params=""
+    '';
+
+  };
+
+}
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 00e6240f531d..0c355c8a062c 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -103,6 +103,7 @@
   ./hardware/video/amdgpu-pro.nix
   ./hardware/video/bumblebee.nix
   ./hardware/video/capture/mwprocapture.nix
+  ./hardware/video/capture/mwecocapture.nix
   ./hardware/video/displaylink.nix
   ./hardware/video/nvidia.nix
   ./hardware/video/switcheroo-control.nix
diff --git a/pkgs/os-specific/linux/mwecocapture/default.nix b/pkgs/os-specific/linux/mwecocapture/default.nix
new file mode 100644
index 000000000000..f9c587ab5e95
--- /dev/null
+++ b/pkgs/os-specific/linux/mwecocapture/default.nix
@@ -0,0 +1,57 @@
+{ lib, stdenv, fetchurl, kernel, alsa-lib }:
+
+with lib;
+
+let
+  bits =
+    if stdenv.is64bit then "64"
+    else "32";
+
+  libpath = makeLibraryPath [ stdenv.cc.cc stdenv.cc.libc alsa-lib ];
+
+in
+stdenv.mkDerivation rec {
+  pname = "mwecocapture";
+  driverVersion = "1.4.227";
+  version = "${driverVersion}-${kernel.version}";
+
+  src = fetchurl {
+    url = "https://www.magewell.com/files/drivers/EcoCaptureForLinuxX86_${driverVersion}.tar.gz";
+    sha256 = "sha256-ANnXCNNvdo0PzzzE9XDZWCqKu5NM5SGSMs5IgXJTkIk=";
+  };
+
+  nativeBuildInputs = kernel.moduleBuildDependencies;
+
+  preConfigure = ''
+    cd ./driver
+    export INSTALL_MOD_PATH="$out"
+  '';
+
+  hardeningDisable = [ "pic" "format" ];
+
+  makeFlags = [
+    "KERNELDIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
+  ];
+
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=implicit-fallthrough";
+
+  postInstall = ''
+    cd ../
+    mkdir -p $out/bin
+    cp bin/mweco-info_${bits} $out/bin/mweco-info
+    cp -r res $out
+
+    patchelf \
+      --set-interpreter $(cat ${stdenv.cc}/nix-support/dynamic-linker) \
+      --set-rpath "${libpath}" \
+      "$out"/bin/mweco-info
+  '';
+
+  meta = {
+    homepage = "https://www.magewell.com/";
+    description = "Linux driver for the Magewell Eco Capture family";
+    license = licenses.unfreeRedistributable;
+    maintainers = with maintainers; [ hmelder ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index dc71b01f3c26..6cf56d9fb9cc 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -467,6 +467,8 @@ in {
     mba6x_bl = callPackage ../os-specific/linux/mba6x_bl { };
 
     mwprocapture = callPackage ../os-specific/linux/mwprocapture { };
+    
+    mwecocapture = callPackage ../os-specific/linux/mwecocapture { };
 
     mxu11x0 = callPackage ../os-specific/linux/mxu11x0 { };
 

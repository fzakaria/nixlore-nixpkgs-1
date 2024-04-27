From: "Albert Safin" <xzfcpw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] intel-vtune-sepdk: init
Date: Sat, 27 Apr 2024 03:47:56 +0000
Message-ID: <307132.patch.26dc08626bce@nixpkgs.nixlore.dev>
In-Reply-To: <307132@nixpkgs.nixlore.dev>
References: <307132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307132/commits/26dc08626bcef7802e58d4e1d50b99ab71f1a60d
X-GitHub-Login: xzfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linux/intel-vtune-sepdk/default.nix       | 106 ++++++++++++++++++
 pkgs/top-level/linux-kernels.nix              |   2 +
 2 files changed, 108 insertions(+)
 create mode 100644 pkgs/os-specific/linux/intel-vtune-sepdk/default.nix

diff --git a/pkgs/os-specific/linux/intel-vtune-sepdk/default.nix b/pkgs/os-specific/linux/intel-vtune-sepdk/default.nix
new file mode 100644
index 000000000000..bd69321476c5
--- /dev/null
+++ b/pkgs/os-specific/linux/intel-vtune-sepdk/default.nix
@@ -0,0 +1,106 @@
+{
+  bash,
+  coreutils,
+  gnugrep,
+  gnused,
+  intel-oneapi-vtune,
+  kernel,
+  kmod,
+  lib,
+  makeWrapper,
+  p7zip,
+  procps,
+  python3,
+  shadow,
+  stdenv,
+  which,
+}:
+
+let
+  binPath = lib.makeBinPath [
+    bash
+    coreutils
+    gnugrep
+    gnused
+    kmod
+    procps
+    python3
+    shadow
+    which
+  ];
+  libexecDir = "\${out}/libexec/intel-vtune-sepdk";
+  modDestDir = "$out/lib/modules/${kernel.modDirVersion}/kernel/drivers/platform/x86";
+  versionMajorMinor = lib.versions.majorMinor intel-oneapi-vtune.version;
+in
+stdenv.mkDerivation {
+  pname = "intel-vtune-sepdk";
+  version = "${intel-oneapi-vtune.version}-${kernel.version}";
+
+  inherit (intel-oneapi-vtune) src;
+
+  hardeningDisable = [ "pic" ];
+
+  nativeBuildInputs = [
+    makeWrapper
+    p7zip
+  ] ++ kernel.moduleBuildDependencies;
+
+  makeFlags = [
+    "KERNEL_SRC_DIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
+    "KERNEL_VERSION=${kernel.modDirVersion}" # Output of `uname -r`
+    "MACH=x86_64" # Output of `uname -m`
+    "SMP=1"
+    "VERBOSE=1"
+    "INSTALL=${libexecDir}"
+  ];
+
+  unpackPhase = ''
+    runHook preUnpack
+    7za x $src _installdir/vtune/${versionMajorMinor}/sepdk
+    cd _installdir/vtune/${versionMajorMinor}/sepdk/src
+    runHook postUnpack
+  '';
+
+  prePatch = ''
+    # Allow using --load-in-tree-driver option
+    substituteInPlace insmod-sep pax/insmod-pax socperf/src/insmod-socperf \
+      --replace-fail IS_INTREE_DRIVER_OS=0 IS_INTREE_DRIVER_OS=1
+  '';
+
+  preBuild = ''
+    makeFlags="$makeFlags KBUILD_EXTRA_SYMBOLS=$PWD/socperf/src/Module.symvers"
+  '';
+
+  preInstall = "mkdir -p ${libexecDir}";
+
+  postInstall = ''
+    # Install wrappers to bin
+    for i in insmod-sep pax/insmod-pax socperf/src/insmod-socperf \
+             rmmod-sep  pax/rmmod-pax  socperf/src/rmmod-socperf; do
+      sed -i '
+        s/^PATH=/# &/;
+        # Do not check for su to make it usable with clean PATH (e.g. as systemd service)
+        s/\(\bCOMMANDS_TO_CHECK="[^"]*\)''${SU}\([^"]*"\)/\1\2/;
+      ' ${libexecDir}/$i
+      makeWrapper ${libexecDir}/$i $out/bin/''${i##*/} --prefix PATH : "${binPath}"
+    done
+
+    # Install kernel modules
+    mkdir -p ${modDestDir}/{socperf,sepdk/sep,sepdk/pax}
+    ln -s ${libexecDir}/sep5-*.ko ${modDestDir}/sepdk/sep/sep5.ko
+    ln -s ${libexecDir}/pax/pax-*.ko ${modDestDir}/sepdk/pax/pax.ko
+    ln -s ${libexecDir}/socperf/src/socperf3-*.ko ${modDestDir}/socperf/socperf3.ko
+  '';
+
+  meta = {
+    description = "Kernel module for Intel VTune Profiler";
+    homepage = "https://www.intel.com/content/www/us/en/docs/vtune-profiler/user-guide/2024-0/sep-driver.html";
+    license = [
+      lib.licenses.bsd3
+      lib.licenses.gpl2Only
+      lib.licenses.unfree
+    ];
+    maintainers = [ lib.maintainers.xzfc ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index 3cabaec2c7b1..9b07bbcd7189 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -392,6 +392,8 @@ in {
 
     intel-speed-select = if lib.versionAtLeast kernel.version "5.3" then callPackage ../os-specific/linux/intel-speed-select { } else null;
 
+    intel-vtune-sepdk = callPackage ../os-specific/linux/intel-vtune-sepdk { };
+
     ipu6-drivers = callPackage ../os-specific/linux/ipu6-drivers {};
 
     ivsc-driver = callPackage ../os-specific/linux/ivsc-driver {};

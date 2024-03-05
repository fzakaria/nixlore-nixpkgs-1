From: "Jonathan Rudenberg" <jonathan@titanous.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.scst: init at 3.8
Date: Tue, 05 Mar 2024 22:54:49 +0000
Message-ID: <293610.patch.1afdea35d721@nixpkgs.nixlore.dev>
In-Reply-To: <293610@nixpkgs.nixlore.dev>
References: <293610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293610/commits/1afdea35d721dfa0b896716679ab04231571b852
X-GitHub-Login: titanous
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/scst/default.nix | 61 +++++++++++++++++++++++++
 pkgs/top-level/linux-kernels.nix        |  2 +
 2 files changed, 63 insertions(+)
 create mode 100644 pkgs/os-specific/linux/scst/default.nix

diff --git a/pkgs/os-specific/linux/scst/default.nix b/pkgs/os-specific/linux/scst/default.nix
new file mode 100644
index 000000000000..a7074f67d4e1
--- /dev/null
+++ b/pkgs/os-specific/linux/scst/default.nix
@@ -0,0 +1,61 @@
+{ lib, stdenv, bash, fetchFromGitHub, kernel }:
+
+stdenv.mkDerivation rec {
+  version = "3.8";
+  name = "scst-${version}-${kernel.version}";
+
+  src = fetchFromGitHub {
+    owner = "SCST-project";
+    repo = "scst";
+    rev = "v${version}";
+    hash = "sha256-pXpnf8oBwELPGB8aZtgD5X9nV8IZB+cQHZvAfoB71yA=";
+  };
+
+  nativeBuildInputs = kernel.moduleBuildDependencies;
+
+  hardeningDisable = [ "pic" ];
+
+  outputs = [ "out" "bin" ];
+
+  postPatch = ''
+    shopt -s globstar
+    substituteInPlace \
+      **/Makefile \
+      scripts/list-source-files \
+      scripts/sign-modules \
+      --replace-quiet "/bin/bash" "${lib.getExe bash}"
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+
+    export KDIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build
+    export BUILD_2X_MODULE=y CONFIG_SCSI_QLA_FC=y CONFIG_SCSI_QLA2XXX_TARGET=y
+
+    make 2release
+    for d in scst fcst iscsi-scst qla2x00t-32gbit/qla2x00-target scst_local srpt; do
+      make -C $d
+    done
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    for d in scst fcst iscsi-scst qla2x00t-32gbit/qla2x00-target scst_local srpt; do
+      make PREFIX="" DESTDIR=$bin INSTALL_MOD_PATH=$out -C $d install
+    done
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "SCST SCSI target subsystem and QLogic Fibre Channel HBA kernel modules";
+    homepage = "https://scst.sourceforge.net";
+    license = licenses.gpl2Only;
+    maintainers = with maintainers; [ titanous ];
+    platforms = platforms.linux;
+    outputsToInstall = [ "out" "bin" ];
+  };
+}
diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index b0400cfeab01..2d482147697b 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -492,6 +492,8 @@ in {
 
     rr-zen_workaround = callPackage ../development/tools/analysis/rr/zen_workaround.nix { };
 
+    scst = callPackage ../os-specific/linux/scst {};
+
     shufflecake = callPackage ../os-specific/linux/shufflecake {};
 
     sysdig = callPackage ../os-specific/linux/sysdig {};

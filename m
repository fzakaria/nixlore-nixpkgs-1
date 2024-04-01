From: =?utf-8?q?Thea_Sch=C3=B6bl?= <dev@theaninova.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] linuxPackages.hid-fanatecff: init at 0.1.0
Date: Mon, 01 Apr 2024 12:57:25 +0000
Message-ID: <300682.patch.e349dcdd83c5@nixpkgs.nixlore.dev>
In-Reply-To: <300682@nixpkgs.nixlore.dev>
References: <300682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300682/commits/e349dcdd83c55efc129c0e3a4671088d39f51202
X-GitHub-Login: Theaninova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linux/hid-fanatecff/default.nix           | 59 +++++++++++++++++++
 pkgs/top-level/linux-kernels.nix              |  2 +
 2 files changed, 61 insertions(+)
 create mode 100644 pkgs/os-specific/linux/hid-fanatecff/default.nix

diff --git a/pkgs/os-specific/linux/hid-fanatecff/default.nix b/pkgs/os-specific/linux/hid-fanatecff/default.nix
new file mode 100644
index 000000000000..a962b07681a4
--- /dev/null
+++ b/pkgs/os-specific/linux/hid-fanatecff/default.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  stdenv,
+  kernel,
+  fetchFromGitHub,
+  linuxConsoleTools,
+  bash,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "hid-fanatecff";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "gotzl";
+    repo = "hid-fanatecff";
+    rev = lib.versions.majorMinor version;
+    hash = "sha256-1Nm/34Er/qfel9LJp++IWd7cTh2Wi93Kgd28YLMVvWo=";
+  };
+
+  nativeBuildInputs = kernel.moduleBuildDependencies;
+
+  makeFlags = kernel.makeFlags ++ [
+    "KVERSION=${kernel.modDirVersion}"
+    "KERNEL_SRC=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
+  ];
+
+  patchPhase = ''
+    runHook prePatch
+
+    substituteInPlace fanatec.rules \
+      --replace-fail "/bin/sh" "${bash}/bin/sh"
+    substituteInPlace fanatec.rules \
+      --replace-fail "/usr/bin/evdev-joystick" "${linuxConsoleTools}/bin/evdev-joystick"
+
+    runHook postPatch
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/etc/udev/rules.d
+    cp ${src}/fanatec.rules $out/etc/udev/rules.d/99-fanatec.rules
+
+    mkdir -p $out/lib/modules/${kernel.modDirVersion}/kernel/drivers/hid
+    cp hid-fanatec.ko $out/lib/modules/${kernel.modDirVersion}/kernel/drivers/hid
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Driver to support FANATEC input devices, in particular ForceFeedback of various wheel-bases";
+    homepage = "https://github.com/gotzl/hid-fanatecff";
+    license = licenses.gpl2Only;
+    maintainers = with maintainers; [ theaninova ];
+    platforms = platforms.linux;
+    broken = stdenv.isAarch64;
+  };
+}
diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index 307576e85687..65f9ae61cd1d 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -348,6 +348,8 @@ in {
 
     gcadapter-oc-kmod = callPackage ../os-specific/linux/gcadapter-oc-kmod { };
 
+    hid-fanatecff = callPackage ../os-specific/linux/hid-fanatecff { };
+
     hyperv-daemons = callPackage ../os-specific/linux/hyperv-daemons { };
 
     e1000e = if lib.versionOlder kernel.version "4.10" then  callPackage ../os-specific/linux/e1000e {} else null;

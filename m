From: "aprilthepink" <aprl@acab.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] tuxedo-drivers: init at 4.3.0
Date: Sat, 21 Sep 2024 11:51:07 +0000
Message-ID: <343483.patch.df385b2a1e5b@nixpkgs.nixlore.dev>
In-Reply-To: <343483@nixpkgs.nixlore.dev>
References: <343483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343483/commits/df385b2a1e5b9b88ea1450f90ebcbe5ef2a2c608
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linux/tuxedo-drivers/default.nix          | 36 +++++++++++++++++++
 pkgs/top-level/linux-kernels.nix              |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/os-specific/linux/tuxedo-drivers/default.nix

diff --git a/pkgs/os-specific/linux/tuxedo-drivers/default.nix b/pkgs/os-specific/linux/tuxedo-drivers/default.nix
new file mode 100644
index 000000000000..b1e549e1b207
--- /dev/null
+++ b/pkgs/os-specific/linux/tuxedo-drivers/default.nix
@@ -0,0 +1,36 @@
+{ lib, stdenv, fetchFromGitLab, kernel, kmod, pahole }:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "tuxedo-drivers-${kernel.version}";
+  version = "4.3.0";
+
+  src = fetchFromGitLab {
+    owner = "tuxedocomputers/development/packages";
+    repo = "tuxedo-drivers";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-IZ1K7n4OrhI52u7EH0ljVkKwc/uf53sMd9qpTLjvzls=";
+  };
+
+  buildInputs = [ pahole ];
+  nativeBuildInputs = [ kmod ] ++ kernel.moduleBuildDependencies;
+
+  makeFlags = kernel.makeFlags ++ [
+    "KERNELRELEASE=${kernel.modDirVersion}"
+    "KDIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
+    "INSTALL_MOD_PATH=$(out)"
+  ];
+
+  meta = {
+    broken = stdenv.isAarch64 || (lib.versionOlder kernel.version "5.5");
+    description = "Drivers for several platform devices for TUXEDO notebooks";
+    homepage = "https://gitlab.com/tuxedocomputers/development/packages/tuxedo-drivers";
+    license = lib.licenses.gpl3Plus;
+    longDescription = ''
+      This driver provides support for Fn keys, brightness/color/mode for most TUXEDO
+      keyboards (except white backlight-only models) and a hardware I/O driver for
+      the TUXEDO Control center.
+    '';
+    maintainers = [ lib.maintainers.aprl ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index cbcee495efd8..f0669d0db59b 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -494,6 +494,8 @@ in {
 
     rust-out-of-tree-module = if lib.versionAtLeast kernel.version "6.7" then callPackage ../os-specific/linux/rust-out-of-tree-module { } else null;
 
+    tuxedo-drivers = if lib.versionAtLeast kernel.version "4.14" then callPackage ../os-specific/linux/tuxedo-drivers { } else null;
+
     tuxedo-keyboard = if lib.versionAtLeast kernel.version "4.14" then callPackage ../os-specific/linux/tuxedo-keyboard { } else null;
 
     jool = callPackage ../os-specific/linux/jool { };

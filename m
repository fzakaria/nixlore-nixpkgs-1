From: "Tomodachi94" <tomodachi94@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxKernel.packages.hpuefi-mod: init at 3.05
Date: Wed, 24 Jul 2024 15:10:45 +0000
Message-ID: <329676.patch.576849170c64@nixpkgs.nixlore.dev>
In-Reply-To: <329676@nixpkgs.nixlore.dev>
References: <329676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329676/commits/576849170c64b2f04f4b245fb34057bd30c116e5
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 33825e39121822f5091ddf1ebf062047e9d0160f)
---
 pkgs/os-specific/linux/hpuefi-mod/default.nix | 43 +++++++++++++++++++
 pkgs/top-level/linux-kernels.nix              |  2 +
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/os-specific/linux/hpuefi-mod/default.nix

diff --git a/pkgs/os-specific/linux/hpuefi-mod/default.nix b/pkgs/os-specific/linux/hpuefi-mod/default.nix
new file mode 100644
index 000000000000..201d1ea50153
--- /dev/null
+++ b/pkgs/os-specific/linux/hpuefi-mod/default.nix
@@ -0,0 +1,43 @@
+{
+  stdenv,
+  fetchzip,
+  kernel,
+  lib,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "hpuefi-mod";
+  version = "3.05";
+
+  src = fetchzip {
+    url = "https://ftp.hp.com/pub/softpaq/sp150501-151000/sp150953.tgz";
+    hash = "sha256-ofzqu5Y2g+QU0myJ4SF39ZJGXH1zXzX1Ys2FhXVTQKE=";
+    stripRoot = false;
+  };
+
+  nativeBuildInputs = kernel.moduleBuildDependencies;
+  strictDeps = true;
+
+  makeFlags = [
+    "KVERS=${kernel.modDirVersion}"
+    "KSRC=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
+    "DESTDIR=$(out)"
+  ];
+
+  unpackPhase = ''
+    tar -xzf "$src/non-rpms/hpuefi-mod-${finalAttrs.version}.tgz"
+    cd hpuefi-mod-${finalAttrs.version}
+  '';
+
+  prePatch = ''
+    substituteInPlace "Makefile" \
+      --replace depmod \#
+  '';
+
+  meta = {
+    homepage = "https://ftp.hp.com/pub/caps-softpaq/cmit/linuxtools/HP_LinuxTools.html";
+    description = "Kernel module for managing BIOS settings and updating BIOS firmware on supported HP computers";
+    license = lib.licenses.gpl2Only; # See "License" section in ./non-rpms/hpuefi-mod-*.tgz/README
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ tomodachi94 ];
+  };
+})
diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index 96efcc94621c..a057d451fa5e 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -598,6 +598,8 @@ in {
 
     hid-tmff2 = callPackage ../os-specific/linux/hid-tmff2 { };
 
+    hpuefi-mod = callPackage ../os-specific/linux/hpuefi-mod { };
+
     drbd = callPackage ../os-specific/linux/drbd/driver.nix { };
 
   } // lib.optionalAttrs config.allowAliases {

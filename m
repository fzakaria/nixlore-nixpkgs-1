From: "Cryolitia PukNgae" <Cryolitia@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] xpad-noone: init at 0-unstable-2024-01-10
Date: Fri, 14 Mar 2025 07:40:15 +0000
Message-ID: <389752.patch.d33b0f613baf@nixpkgs.nixlore.dev>
In-Reply-To: <389752@nixpkgs.nixlore.dev>
References: <389752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389752/commits/d33b0f613bafc7bf93ac8452fc89186611063332
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/xpad-noone/default.nix | 45 +++++++++++++++++++
 pkgs/top-level/linux-kernels.nix              |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/os-specific/linux/xpad-noone/default.nix

diff --git a/pkgs/os-specific/linux/xpad-noone/default.nix b/pkgs/os-specific/linux/xpad-noone/default.nix
new file mode 100644
index 000000000000..b82955345ddc
--- /dev/null
+++ b/pkgs/os-specific/linux/xpad-noone/default.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  kernel,
+}:
+
+stdenv.mkDerivation (finalAttr: {
+  pname = "xpad-noone";
+  version = "0-unstable-2024-01-10";
+
+  src = fetchFromGitHub {
+    owner = "medusalix";
+    repo = finalAttr.pname;
+    rev = "c3d1610";
+    hash = "sha256-jDRyvbU9GsnM1ARTuwnoD7ZXlfBxne13UpSKRo7HHSY=";
+  };
+
+  hardeningDisable = [ "pic" ];
+
+  nativeBuildInputs = kernel.moduleBuildDependencies;
+
+  postPatch = ''
+    substituteInPlace Makefile --replace-fail "/lib/modules/\$(shell uname -r)/build" "${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install *.ko -Dm444 -t $out/lib/modules/${kernel.modDirVersion}/kernel/drivers/xpad-noone
+
+    runHook postInstall
+  '';
+
+  meta = {
+    homepage = "https://github.com/medusalix/xpad-noone";
+    description = "Xpad driver from the Linux kernel with support for Xbox One controllers removed";
+    license = with lib.licenses; [
+      gpl2Only
+    ];
+    maintainers = with lib.maintainers; [ Cryolitia ];
+    platforms = lib.platforms.linux;
+    broken = kernel.kernelOlder "5.15";
+  };
+})
diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index db1c98f732eb..a02a55e339b4 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -637,6 +637,8 @@ in {
 
     tsme-test = callPackage ../os-specific/linux/tsme-test { };
 
+    xpad-noone = callPackage ../os-specific/linux/xpad-noone { };
+
   } // lib.optionalAttrs config.allowAliases {
     zfs = throw "linuxPackages.zfs has been removed, use zfs_* instead, or linuxPackages.\${pkgs.zfs.kernelModuleAttribute}"; # added 2025-01-23
     zfs_2_1 = throw "zfs_2_1 has been removed"; # added 2024-12-25;

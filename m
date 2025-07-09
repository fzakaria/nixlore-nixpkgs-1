From: "ern775" <eren.demir2479090@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] hp-omen-wmi: init at rebase-16.5
Date: Wed, 09 Jul 2025 10:39:58 +0000
Message-ID: <423745.patch.b38295d8f415@nixpkgs.nixlore.dev>
In-Reply-To: <423745@nixpkgs.nixlore.dev>
References: <423745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423745/commits/b38295d8f415da452607d07c81a4068c9ad33ce0
X-GitHub-Login: ern775
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../os-specific/linux/hp-omen-wmi/default.nix | 47 +++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/os-specific/linux/hp-omen-wmi/default.nix

diff --git a/pkgs/os-specific/linux/hp-omen-wmi/default.nix b/pkgs/os-specific/linux/hp-omen-wmi/default.nix
new file mode 100644
index 000000000000..50a202dd1b46
--- /dev/null
+++ b/pkgs/os-specific/linux/hp-omen-wmi/default.nix
@@ -0,0 +1,47 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  kernel,
+  kernelModuleMakeFlags,
+}:
+stdenv.mkDerivation rec {
+  pname = "hp-omen-wmi";
+  version = "rebase-6.15";
+
+  src = fetchFromGitHub {
+    owner = "ranisalt";
+    repo = "hp-omen-linux-module";
+    rev = "${version}";
+    hash = "sha256-IOXHzcCB0n1InMjeIu3XYEJ4bhbHS3NIlS8/+4XIwkQ=";
+  };
+
+  setSourceRoot = ''
+    export sourceRoot=$(pwd)/source/src
+  '';
+
+  nativeBuildInputs = kernel.moduleBuildDependencies;
+
+  makeFlags = kernelModuleMakeFlags ++ [
+    "KERNELDIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
+    "-C"
+    "${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
+    "M=$(sourceRoot)"
+  ];
+
+  enableParallelBuilding = true;
+
+  buildFlags = [ "modules" ];
+
+  installFlags = [ "INSTALL_MOD_PATH=${placeholder "out"}" ];
+
+  installTargets = [ "modules_install" ];
+
+  meta = with lib; {
+    description = "Linux kernel module for HP Omen Keyboards";
+    homepage = "https://github.com/ranisalt/hp-omen-linux-module";
+    license = licenses.gpl2;
+    maintainers = with maintainers; [ ern775 ];
+    platforms = platforms.linux;
+  };
+}

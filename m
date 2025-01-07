From: "Tyler Hardin" <th020394@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] amdgpu-i2c: init at 0.0.1
Date: Tue, 07 Jan 2025 00:41:01 +0000
Message-ID: <371618.patch.6c57863a0e41@nixpkgs.nixlore.dev>
In-Reply-To: <371618@nixpkgs.nixlore.dev>
References: <371618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371618/commits/6c57863a0e411b8cd5651ff89ec3ba7a052b7aef
X-GitHub-Login: Tyler-Hardin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This module exposes the i2c interfaces necessary for OpenRGB and similar
tools to set colors on the GPU.
---
 maintainers/maintainer-list.nix               |  6 +++
 pkgs/os-specific/linux/amdgpu-i2c/default.nix | 39 +++++++++++++++++++
 pkgs/top-level/linux-kernels.nix              |  2 +
 3 files changed, 47 insertions(+)
 create mode 100644 pkgs/os-specific/linux/amdgpu-i2c/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 3e1a1e1cbcfe..6ecaf66f4f59 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -22587,6 +22587,12 @@
     githubId = 1141680;
     name = "Thane Gill";
   };
+  thardin = {
+    email = "th020394@gmail.com";
+    github = "Tyler-Hardin";
+    githubId = 5404976;
+    name = "Tyler Hardin";
+  };
   thblt = {
     name = "Thibault Polge";
     email = "thibault@thb.lt";
diff --git a/pkgs/os-specific/linux/amdgpu-i2c/default.nix b/pkgs/os-specific/linux/amdgpu-i2c/default.nix
new file mode 100644
index 000000000000..e8d3d9235b9a
--- /dev/null
+++ b/pkgs/os-specific/linux/amdgpu-i2c/default.nix
@@ -0,0 +1,39 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  kernel,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "amdgpu-i2c";
+  version = "0.0.1";
+
+  src = fetchFromGitHub {
+    owner = "twifty";
+    repo = pname;
+    rev = "master";
+    sha256 = "sha256-GVyrwnwNSBW4OCNDqQMU6e31C4bG14arC0MPkRWfiJQ=";
+  };
+
+  hardeningDisable = [ "pic" ];
+
+  nativeBuildInputs = kernel.moduleBuildDependencies;
+
+  KDIR = "${kernel.dev}/lib/modules/${kernel.modDirVersion}/build";
+
+  buildPhase = "make -C ${KDIR} M=/build/source modules";
+  installPhase = ''
+    make -C ${KDIR} M=/build/source INSTALL_MOD_PATH="$out" modules_install
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/twifty/amd-gpu-i2c";
+    downloadPage = "https://github.com/twifty/amd-gpu-i2c";
+    description = "Exposes i2c interface to set colors on AMD GPUs";
+    broken = lib.versionOlder kernel.version "6.11.0";
+    license = licenses.gpl2Plus;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ thardin ];
+  };
+}
diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index 0eed40c970a8..bcec35cad05b 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -324,6 +324,8 @@ in {
 
     akvcam = callPackage ../os-specific/linux/akvcam { };
 
+    amdgpui2c = callPackage ../os-specific/linux/amdgpu-i2c { };
+
     amneziawg = callPackage ../os-specific/linux/amneziawg { };
 
     apfs = callPackage ../os-specific/linux/apfs { };

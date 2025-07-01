From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.tt-kmd: init at 2.0.0
Date: Tue, 01 Jul 2025 04:09:41 +0000
Message-ID: <421385.patch.37f9f51c1071@nixpkgs.nixlore.dev>
In-Reply-To: <421385@nixpkgs.nixlore.dev>
References: <421385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421385/commits/37f9f51c1071cf78ab40fce9ca2f9df449d44e15
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/tt-kmd/default.nix | 43 +++++++++++++++++++++++
 pkgs/top-level/linux-kernels.nix          |  2 ++
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/os-specific/linux/tt-kmd/default.nix

diff --git a/pkgs/os-specific/linux/tt-kmd/default.nix b/pkgs/os-specific/linux/tt-kmd/default.nix
new file mode 100644
index 000000000000..9de08e1c1824
--- /dev/null
+++ b/pkgs/os-specific/linux/tt-kmd/default.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  kernel,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "tt-kmd";
+  version = "2.0.0";
+
+  src = fetchFromGitHub {
+    owner = "tenstorrent";
+    repo = "tt-kmd";
+    tag = "ttkmd-${finalAttrs.version}";
+    hash = "sha256-Y85857oWzsltRyRWpK8Wi0H38mBFwqM3+iXkwVK4DPY=";
+  };
+
+  nativeBuildInputs = kernel.moduleBuildDependencies;
+
+  buildFlags = [
+    "KDIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
+  ];
+
+  installFlags = finalAttrs.buildFlags ++ [
+    "INSTALL_MOD_PATH=${placeholder "out"}"
+    "INSTALL_MOD_DIR=misc"
+  ];
+
+  installTargets = [ "modules_install" ];
+
+  postInstall = ''
+    mkdir -p $out/lib/udev/rules.d
+    cp udev-50-tenstorrent.rules $out/lib/udev/rules.d/50-tenstorrent.rules
+  '';
+
+  meta = {
+    description = "Tenstorrent Kernel Module";
+    homepage = "https://github.com/tenstorrent/tt-kmd";
+    maintainers = with lib.maintainers; [ RossComputerGuy ];
+    license = with lib.licenses; [ gpl2Only ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index 9bd2dfa75fd1..b9b170c08426 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -624,6 +624,8 @@ in
 
         tp_smapi = callPackage ../os-specific/linux/tp_smapi { };
 
+        tt-kmd = callPackage ../os-specific/linux/tt-kmd { };
+
         turbostat = callPackage ../os-specific/linux/turbostat { };
 
         corefreq = callPackage ../os-specific/linux/corefreq { };

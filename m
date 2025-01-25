From: "David Knaack" <davidkna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] r8126: init at 10.014.01
Date: Sat, 25 Jan 2025 18:06:17 +0000
Message-ID: <376766.patch.6853dcf3c8ac@nixpkgs.nixlore.dev>
In-Reply-To: <376766@nixpkgs.nixlore.dev>
References: <376766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376766/commits/6853dcf3c8ac1492a35d54a62da2233a35286810
X-GitHub-Login: davidkna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/r8126/default.nix | 50 ++++++++++++++++++++++++
 pkgs/top-level/linux-kernels.nix         |  2 +
 2 files changed, 52 insertions(+)
 create mode 100644 pkgs/os-specific/linux/r8126/default.nix

diff --git a/pkgs/os-specific/linux/r8126/default.nix b/pkgs/os-specific/linux/r8126/default.nix
new file mode 100644
index 000000000000..b0db92d7b01e
--- /dev/null
+++ b/pkgs/os-specific/linux/r8126/default.nix
@@ -0,0 +1,50 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  kernel,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "r8126";
+  # On update please verify (using `diff -r`) that the source matches the
+  # realtek version.
+  version = "10.014.01";
+
+  # This is a mirror. The original website[1] doesn't allow non-interactive
+  # downloads.
+  # [1] https://www.realtek.com/Download/List?cate_id=584
+  src = fetchFromGitHub {
+    owner = "openwrt";
+    repo = "rtl8126";
+    tag = finalAttrs.version;
+    hash = "sha256-NSi95L5PN+o9z7N3zFjcYk2nQjY03csUBp0saakaqlE=";
+  };
+
+  hardeningDisable = [ "pic" ];
+
+  nativeBuildInputs = kernel.moduleBuildDependencies;
+
+  preBuild = ''
+    substituteInPlace Makefile --replace-fail "BASEDIR :=" "BASEDIR ?="
+    substituteInPlace Makefile --replace-fail "modules_install" "INSTALL_MOD_PATH=$out modules_install"
+  '';
+
+  makeFlags = [
+    "BASEDIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}"
+  ];
+
+  buildFlags = [ "modules" ];
+
+  meta = {
+    homepage = "https://github.com/openwrt/rtl8126";
+    downloadPage = "https://www.realtek.com/Download/List?cate_id=584";
+    description = "Realtek r8126 driver";
+    longDescription = ''
+      A kernel module for Realtek 8126 5G network cards.
+    '';
+    license = lib.licenses.gpl2Only;
+    platforms = lib.platforms.linux;
+    maintainers = [ lib.maintainers.davidkna ];
+  };
+})
diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index a63c22a7a8c9..9100b7cb4723 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -458,6 +458,8 @@ in {
 
     r8125 = callPackage ../os-specific/linux/r8125 { };
 
+    r8126 = callPackage ../os-specific/linux/r8126 { };
+
     r8168 = callPackage ../os-specific/linux/r8168 { };
 
     rtl8188eus-aircrack = callPackage ../os-specific/linux/rtl8188eus-aircrack { };

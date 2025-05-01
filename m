From: "Wakimizu" <wakimizu@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tcp-brutal: init at 1.0.3
Date: Thu, 01 May 2025 09:02:49 +0000
Message-ID: <403253.patch.5adddbfa0f30@nixpkgs.nixlore.dev>
In-Reply-To: <403253@nixpkgs.nixlore.dev>
References: <403253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403253/commits/5adddbfa0f3005f129332741704647c0085c3118
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/tcp-brutal/default.nix | 40 +++++++++++++++++++
 pkgs/top-level/linux-kernels.nix              |  6 +++
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/os-specific/linux/tcp-brutal/default.nix

diff --git a/pkgs/os-specific/linux/tcp-brutal/default.nix b/pkgs/os-specific/linux/tcp-brutal/default.nix
new file mode 100644
index 000000000000..7dc51e3b5755
--- /dev/null
+++ b/pkgs/os-specific/linux/tcp-brutal/default.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  kernel,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  name = "tcp-brutal-${finalAttrs.version}-${kernel.version}";
+  version = "1.0.3";
+
+  src = fetchFromGitHub {
+    owner = "apernet";
+    repo = "tcp-brutal";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-rx8JgQtelssslJhFAEKq73LsiHGPoML9Gxvw0lsLacI=";
+  };
+
+  hardeningDisable = [ "pic" ];
+
+  nativeBuildInputs = kernel.moduleBuildDependencies;
+
+  makeFlags = [
+    "KERNEL_RELEASE=${kernel.modDirVersion}"
+    "KERNEL_DIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
+  ];
+
+  installPhase = ''
+    install brutal.ko -Dm444 -t ${placeholder "out"}/lib/modules/${kernel.modDirVersion}/kernel/net/brutal
+  '';
+
+  meta = {
+    description = "Hysteria's congestion control algorithm ported to TCP, as a Linux kernel module";
+    homepage = "https://github.com/apernet/tcp-brutal";
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ wakimizu ];
+    broken = kernel.kernelOlder "4.9";
+  };
+})
diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index 900ef2f76a26..d924ada46752 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -579,6 +579,12 @@ in
           else
             null;
 
+        tcp-brutal =
+          if lib.versionAtLeast kernel.version "4.9" then
+            callPackage ../os-specific/linux/tcp-brutal { }
+          else
+            null;
+
         tuxedo-drivers =
           if lib.versionAtLeast kernel.version "4.14" then
             callPackage ../os-specific/linux/tuxedo-drivers { }

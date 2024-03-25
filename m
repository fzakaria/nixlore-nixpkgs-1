From: "Friedrich Altheide" <11352905+FriedrichAltheide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] systemd: Include upstream patch detecting virtualbox on proprietary system
Date: Mon, 25 Mar 2024 11:34:18 +0000
Message-ID: <298901.patch.ef2dfef3dd12@nixpkgs.nixlore.dev>
In-Reply-To: <298901@nixpkgs.nixlore.dev>
References: <298901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298901/commits/ef2dfef3dd12385513107c1f1920b98b81eefdec
X-GitHub-Login: FriedrichAltheide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Includes upstream systemd patch fixing the detection of an virtualbox VM on a proprietary system

Upstream patch: https://github.com/systemd/systemd/pull/31871
Instead of fetching the patch from the upstream pull request, the patch was added with minor tweaks allowing patching onto a non main branch systemd version.
---
 ...box-detection-on-proprietary-systems.patch | 22 +++++++++++++++++++
 pkgs/os-specific/linux/systemd/default.nix    |  3 +++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/os-specific/linux/systemd/0019-virtualbox-detection-on-proprietary-systems.patch

diff --git a/pkgs/os-specific/linux/systemd/0019-virtualbox-detection-on-proprietary-systems.patch b/pkgs/os-specific/linux/systemd/0019-virtualbox-detection-on-proprietary-systems.patch
new file mode 100644
index 000000000000..be72830b2bc0
--- /dev/null
+++ b/pkgs/os-specific/linux/systemd/0019-virtualbox-detection-on-proprietary-systems.patch
@@ -0,0 +1,22 @@
+From e2d2a5938b9c9ba9bba8edcb85c1da9f0d4b57fc Mon Sep 17 00:00:00 2001
+From: Friedrich Altheide <11352905+FriedrichAltheide@users.noreply.github.com>
+Date: Wed, 20 Mar 2024 17:48:39 +0100
+Subject: [PATCH] basic/virt: Fix virtualbox detection on proprietary system
+ via board_vendor
+
+Identify an virtualbox instance even if product_name, sys_vendor and bios_vendor reflect the
+information of the real hardware, by checking if board_vendor == "Oracle Corporation"
+
+This fixes #13429 again
+The previous fix was removed in #21127
+---
+ src/basic/virt.c | 1 +
+ 1 file changed, 1 insertion(+)
+
+diff --git a/src/basic/virt.c b/src/basic/virt.c
+index b976d2af14f66..7e2c0781fe128 100644
+--- a/src/basic/virt.c
++++ b/src/basic/virt.c
+@@ -181,1 +181,2 @@ static Virtualization detect_vm_dmi_vendor(void) {
+                 { "VirtualBox",            VIRTUALIZATION_ORACLE    },
++                { "Oracle Corporation",    VIRTUALIZATION_ORACLE    }, /* Detect VirtualBox on some proprietary systems via the board_vendor */
diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
index d07150493fc3..7b0b608d0f0a 100644
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -223,6 +223,9 @@ stdenv.mkDerivation (finalAttrs: {
     ./0015-tpm2_context_init-fix-driver-name-checking.patch
     ./0016-systemctl-edit-suggest-systemdctl-edit-runtime-on-sy.patch
     ./0017-meson.build-do-not-create-systemdstatedir.patch
+    # Fixed upstream and included in the main branch
+    # https://github.com/systemd/systemd/pull/31871
+    ./0019-virtualbox-detection-on-proprietary-systems.patch
   ] ++ lib.optional (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isGnu) [
     ./0018-timesyncd-disable-NSCD-when-DNSSEC-validation-is-dis.patch
   ] ++ lib.optional (stdenv.hostPlatform.isPower || stdenv.hostPlatform.isRiscV) [

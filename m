From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_14/14]_linux:_move_platform=E2=80=90specific_configurati?= =?utf-8?q?on_into_`common-config`?=
Date: Wed, 25 Jun 2025 14:28:51 +0000
Message-ID: <419895.patch.d93ce8e54527@nixpkgs.nixlore.dev>
In-Reply-To: <419895@nixpkgs.nixlore.dev>
References: <419895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419895/commits/d93ce8e545278c9951f2851de4df7668af2ea828
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linux/kernel/common-config.nix            | 16 ++++++++++++++
 pkgs/os-specific/linux/kernel/generic.nix     | 21 +------------------
 2 files changed, 17 insertions(+), 20 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index 6b568be4127b..713f66fcc2cd 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -646,6 +646,10 @@ let
       # default to dual role mode
       USB_DWC2_DUAL_ROLE = yes;
       USB_DWC3_DUAL_ROLE = yes;
+
+      # The default (=y) forces us to have the XHCI firmware available in initrd,
+      # which our initrd builder can't currently do easily.
+      USB_XHCI_TEGRA = lib.mkIf stdenv.hostPlatform.isAarch64 module;
     };
 
     usb-serial = {
@@ -742,6 +746,7 @@ let
 
       # Native Language Support modules, needed by some filesystems
       NLS = yes;
+
       NLS_DEFAULT = freeform "utf8";
       NLS_UTF8 = module;
       NLS_CODEPAGE_437 = module; # VFAT default for the codepage= mount option
@@ -969,6 +974,9 @@ let
 
       # Enable device detection on virtio-mmio hypervisors
       VIRTIO_MMIO_CMDLINE_DEVICES = yes;
+
+      # Disabled by default on PowerNV.
+      VIRTIO_MENU = yes;
     };
 
     media = {
@@ -1360,6 +1368,9 @@ let
         # Enable generic kernel watch queues
         # See https://docs.kernel.org/core-api/watch_queue.html
         WATCH_QUEUE = whenAtLeast "5.8" yes;
+
+        # Disabled by default on PowerNV.
+        ATA_SFF = yes;
       }
       //
         lib.optionalAttrs
@@ -1464,6 +1475,11 @@ let
 
         # Enable Intel Turbo Boost Max 3.0
         INTEL_TURBO_MAX_3 = yes;
+      }
+      // lib.optionalAttrs (stdenv.hostPlatform.parsed.cpu == lib.systems.parse.cpuTypes.powerpc64le) {
+        # avoid driver/FS trouble arising from unusual page size
+        PPC_64K_PAGES = no;
+        PPC_4K_PAGES = yes;
       };
 
     accel = {
diff --git a/pkgs/os-specific/linux/kernel/generic.nix b/pkgs/os-specific/linux/kernel/generic.nix
index e311630df9a5..9d28f649e5bb 100644
--- a/pkgs/os-specific/linux/kernel/generic.nix
+++ b/pkgs/os-specific/linux/kernel/generic.nix
@@ -143,26 +143,7 @@ let
       intermediateNixConfig =
         configfile.moduleStructuredConfig.intermediateNixConfig
         # extra config in legacy string format
-        + extraConfig
-        + (
-          if stdenv.hostPlatform.isAarch64 then
-            ''
-              # The default (=y) forces us to have the XHCI firmware available in initrd,
-              # which our initrd builder can't currently do easily.
-              USB_XHCI_TEGRA m
-            ''
-          else if stdenv.hostPlatform.parsed.cpu == lib.systems.parse.cpuTypes.powerpc64le then
-            # avoid driver/FS trouble arising from unusual page size
-            ''
-              PPC_64K_PAGES n
-              PPC_4K_PAGES y
-
-              ATA_SFF y
-              VIRTIO_MENU y
-            ''
-          else
-            ""
-        );
+        + extraConfig;
 
       structuredConfigFromPatches = map (
         {

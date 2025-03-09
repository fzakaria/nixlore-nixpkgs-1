From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/samsung-unified-linux-driver: init
Date: Sun, 09 Mar 2025 18:01:23 +0000
Message-ID: <388490.patch.4a9c6f642c47@nixpkgs.nixlore.dev>
In-Reply-To: <388490@nixpkgs.nixlore.dev>
References: <388490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388490/commits/4a9c6f642c477e0711adbb63c39896a5ee756168
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/samsung-unified-linux-driver.nix     | 46 +++++++++++++++++++
 nixos/modules/module-list.nix                 |  1 +
 .../module.nix                                | 46 -------------------
 3 files changed, 47 insertions(+), 46 deletions(-)
 create mode 100644 nixos/modules/misc/samsung-unified-linux-driver.nix
 delete mode 100644 pkgs/by-name/sa/samsung-unified-linux-driver_1_00_36/module.nix

diff --git a/nixos/modules/misc/samsung-unified-linux-driver.nix b/nixos/modules/misc/samsung-unified-linux-driver.nix
new file mode 100644
index 000000000000..fcc955e816db
--- /dev/null
+++ b/nixos/modules/misc/samsung-unified-linux-driver.nix
@@ -0,0 +1,46 @@
+# the original samsung-unified-linux-driver_1_00_36 has some paths
+# hardcoded in binary files
+#
+# nixos samsung-unified-linux-driver_1_00_36 tries to fix those paths
+# by patching the binaries
+#
+# this module is needed to put the expected files in the new paths
+#
+# printing works without problems
+#
+# scanning works, except one detail: sometimes it is possible to scan
+# more pages in sequence.  most of the time though, scanning stops
+# working after one page.  this problem happens both with scanimage
+# and simple-scan.  errors indicate an I/O error.  scanning works
+# again after turning the device off and on.  atm i have no idea how
+# to fix this and no time to do more about it.
+{
+  config,
+  pkgs,
+  lib ? pkgs.lib,
+  ...
+}:
+let
+  cfg = config.services.samsung-unified-linux-driver;
+  pkg = pkgs.samsung-unified-linux-driver_1;
+in
+{
+  options = {
+    services.samsung-unified-linux-driver = {
+      enable = lib.mkEnableOption "samsung-unified-linux-driver";
+    };
+  };
+  config = lib.mkIf cfg.enable {
+    services.printing.drivers = [ pkg ];
+    hardware.sane.extraBackends = [ pkg ];
+    environment.etc = {
+      "samsung/scanner/share/oem.conf".source = "${pkg}/etc/samsung/scanner/share/oem.conf";
+      "smfp-common/scanner/share/libsane-smfp.cfg".source =
+        "${pkg}/etc/smfp-common/scanner/share/libsane-smfp.cfg";
+      "smfp-common/scanner/share/pagesize.xml".source =
+        "${pkg}/etc/smfp-common/scanner/share/pagesize.xml";
+      "sane.d/smfp.conf".source = "${pkg}/etc/sane.d/smfp.conf";
+      "sane.d/dll.d/smfp-scanner.conf".source = "${pkg}/etc/sane.d/dll.d/smfp-scanner.conf";
+    };
+  };
+}
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index c498c1c61862..d138706378a8 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -875,6 +875,7 @@
   ./services/misc/rkvm.nix
   ./services/misc/rshim.nix
   ./services/misc/safeeyes.nix
+  ./services/misc/samsung-unified-linux-driver.nix
   ./services/misc/sdrplay.nix
   ./services/misc/servarr/lidarr.nix
   ./services/misc/servarr/prowlarr.nix
diff --git a/pkgs/by-name/sa/samsung-unified-linux-driver_1_00_36/module.nix b/pkgs/by-name/sa/samsung-unified-linux-driver_1_00_36/module.nix
deleted file mode 100644
index 63dfb21a31a7..000000000000
--- a/pkgs/by-name/sa/samsung-unified-linux-driver_1_00_36/module.nix
+++ /dev/null
@@ -1,46 +0,0 @@
-# the original samsung-unified-linux-driver_1_00_36 has some paths
-# hardcoded in binary files
-#
-# nixos samsung-unified-linux-driver_1_00_36 tries to fix those paths
-# by patching the binaries
-#
-# this module is needed to put the expected files in the new paths
-#
-# printing works without problems
-#
-# scanning works, except one detail: sometimes it is possible to scan
-# more pages in sequence.  most of the time though, scanning stops
-# working after one page.  this problem happens both with scanimage
-# and simple-scan.  errors indicate an I/O error.  scanning works
-# again after turning the device off and on.  atm i have no idea how
-# to fix this and no time to do more about it.
-{
-  config,
-  pkgs,
-  lib ? pkgs.lib,
-  ...
-}:
-let
-  cfg = config.services.samsung-unified-linux-driver_1_00_36;
-  pkg = pkgs.samsung-unified-linux-driver_1_00_36;
-in
-{
-  options = {
-    services.samsung-unified-linux-driver_1_00_36 = {
-      enable = lib.mkEnableOption "samsung-unified-linux-driver_1_00_36";
-    };
-  };
-  config = lib.mkIf cfg.enable {
-    services.printing.drivers = [ pkg ];
-    hardware.sane.extraBackends = [ pkg ];
-    environment.etc = {
-      "samsung/scanner/share/oem.conf".source = "${pkg}/etc/samsung/scanner/share/oem.conf";
-      "smfp-common/scanner/share/libsane-smfp.cfg".source =
-        "${pkg}/etc/smfp-common/scanner/share/libsane-smfp.cfg";
-      "smfp-common/scanner/share/pagesize.xml".source =
-        "${pkg}/etc/smfp-common/scanner/share/pagesize.xml";
-      "sane.d/smfp.conf".source = "${pkg}/etc/sane.d/smfp.conf";
-      "sane.d/dll.d/smfp-scanner.conf".source = "${pkg}/etc/sane.d/dll.d/smfp-scanner.conf";
-    };
-  };
-}

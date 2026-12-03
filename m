From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] nixos/limine: add installDeviceTree option
Date: Thu, 03 Dec 2026 09:45:20 +0000
Message-ID: <597007.patch.0bcd63840e78@nixpkgs.nixlore.dev>
In-Reply-To: <597007@nixpkgs.nixlore.dev>
References: <597007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597007/commits/0bcd63840e788e8f9005eb41047b06d64e6c4b07
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Opus 5.5
---
 .../boot/loader/limine/limine-install.py      | 10 ++++++++
 .../system/boot/loader/limine/limine.nix      | 23 +++++++++++++++++++
 .../li/limine-install-ng/src/bootspec.rs      | 18 +++++++++++++++
 .../li/limine-install-ng/src/install/conf.rs  |  7 ++++++
 .../by-name/li/limine-install-ng/src/tests.rs | 15 +++++++++++-
 5 files changed, 72 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/loader/limine/limine-install.py b/nixos/modules/system/boot/loader/limine/limine-install.py
index 6b8ef66860d0..4eca73e62b2f 100644
--- a/nixos/modules/system/boot/loader/limine/limine-install.py
+++ b/nixos/modules/system/boot/loader/limine/limine-install.py
@@ -40,6 +40,7 @@ class BootSpec:
     xen: XenBootSpec | None
     initrd: str | None = None
     initrdSecrets: str | None = None
+    devicetree: str | None = None
 
 
 install_config = json.load(open("@configPath@", "r"))
@@ -179,11 +180,17 @@ def bootjson_to_bootspec(bootjson: dict) -> BootSpec:
     extraInitrdExtension = bootjson.get("org.nixos.extra-initrd.v1", {})
     extraInitrdPaths = extraInitrdExtension.get("paths", [])
 
+    # Generations that passed their blob through systemd-boot recorded it there.
+    devicetree = bootjson.get("org.nixos.limine", {}).get("devicetree") or bootjson.get(
+        "org.nixos.systemd-boot", {}
+    ).get("devicetree")
+
     return BootSpec(
         **bootjson["org.nixos.bootspec.v1"],
         specialisations=specialisations,
         xen=xen,
         extraInitrdPaths=extraInitrdPaths,
+        devicetree=devicetree,
     )
 
 
@@ -330,6 +337,9 @@ def config_entry_payload(bootspec: BootSpec, label: str) -> str:
     if resolution is not None:
         entry += f"resolution: {resolution}\n"
 
+    if bootspec.devicetree:
+        entry += "dtb_path: " + get_copied_path_uri(bootspec.devicetree, "dtbs") + "\n"
+
     if bootspec.initrd:
         entry += f"module_path: " + get_kernel_uri(bootspec.initrd) + "\n"
 
diff --git a/nixos/modules/system/boot/loader/limine/limine.nix b/nixos/modules/system/boot/loader/limine/limine.nix
index a75fb146403e..e658d24569e5 100644
--- a/nixos/modules/system/boot/loader/limine/limine.nix
+++ b/nixos/modules/system/boot/loader/limine/limine.nix
@@ -175,6 +175,19 @@ in
       '';
     };
 
+    installDeviceTree = lib.mkOption {
+      default = config.hardware.deviceTree.enable && config.hardware.deviceTree.name != null;
+      defaultText = lib.literalExpression "config.hardware.deviceTree.enable && config.hardware.deviceTree.name != null";
+      type = lib.types.bool;
+      description = ''
+        Whether to install the devicetree blob specified by
+        {option}`hardware.deviceTree.name` and instruct Limine to pass it to
+        Linux instead of the one provided by the firmware.
+
+        Limine ignores the devicetree blob when booting Linux on x86.
+      '';
+    };
+
     additionalFiles = lib.mkOption {
       default = { };
       type = lib.types.attrsOf lib.types.path;
@@ -540,10 +553,20 @@ in
           assertion = cfg.biosSupport -> pkgs.stdenv.hostPlatform.isx86;
           message = "Limine BIOS support is only available on x86 platforms";
         }
+        {
+          assertion =
+            cfg.installDeviceTree
+            -> config.hardware.deviceTree.enable && config.hardware.deviceTree.name != null;
+          message = "Cannot install devicetree without 'config.hardware.deviceTree.enable' enabled and 'config.hardware.deviceTree.name' set";
+        }
       ];
 
       boot.loader.grub.enable = lib.mkDefault false;
 
+      boot.bootspec.extensions."org.nixos.limine" = lib.mkIf cfg.installDeviceTree {
+        devicetree = "${config.hardware.deviceTree.package}/${config.hardware.deviceTree.name}";
+      };
+
       boot.loader.supportsInitrdSecrets = true;
 
       system = {
diff --git a/pkgs/by-name/li/limine-install-ng/src/bootspec.rs b/pkgs/by-name/li/limine-install-ng/src/bootspec.rs
index bfb5c0b11c4d..d3d1d1538688 100644
--- a/pkgs/by-name/li/limine-install-ng/src/bootspec.rs
+++ b/pkgs/by-name/li/limine-install-ng/src/bootspec.rs
@@ -17,6 +17,10 @@ pub struct BootJson {
     pub xen: Option<Xen>,
     #[serde(rename = "org.nixos.extra-initrd.v1")]
     pub extra_initrd: Option<ExtraInitrd>,
+    #[serde(rename = "org.nixos.limine")]
+    pub limine: Option<LoaderExtension>,
+    #[serde(rename = "org.nixos.systemd-boot")]
+    pub systemd_boot: Option<LoaderExtension>,
 }
 
 #[derive(Debug, Deserialize)]
@@ -46,6 +50,12 @@ pub struct ExtraInitrd {
     pub paths: Vec<String>,
 }
 
+/// The part of a bootloader's extension the installer uses.
+#[derive(Debug, Deserialize)]
+pub struct LoaderExtension {
+    pub devicetree: Option<String>,
+}
+
 impl BootJson {
     pub fn load(system: &Path) -> Result<Self> {
         let path = system.join("boot.json");
@@ -56,6 +66,14 @@ impl BootJson {
     pub fn extra_initrd_paths(&self) -> &[String] {
         self.extra_initrd.as_ref().map_or(&[], |e| &e.paths)
     }
+
+    /// The devicetree blob, also of generations that passed it through systemd-boot.
+    pub fn devicetree(&self) -> Option<&str> {
+        [&self.limine, &self.systemd_boot]
+            .into_iter()
+            .flatten()
+            .find_map(|extension| extension.devicetree.as_deref())
+    }
 }
 
 impl BootSpec {
diff --git a/pkgs/by-name/li/limine-install-ng/src/install/conf.rs b/pkgs/by-name/li/limine-install-ng/src/install/conf.rs
index f007492db3c4..9f5dba5d38f5 100644
--- a/pkgs/by-name/li/limine-install-ng/src/install/conf.rs
+++ b/pkgs/by-name/li/limine-install-ng/src/install/conf.rs
@@ -175,6 +175,13 @@ impl Renderer<'_> {
         if let Some(resolution) = &self.config.resolution {
             writeln!(out, "resolution: {resolution}")?;
         }
+        if let Some(devicetree) = boot.devicetree() {
+            writeln!(
+                out,
+                "dtb_path: {}",
+                self.files.copied_path_uri(Path::new(devicetree), "dtbs")?
+            )?;
+        }
         self.write_initrds(&mut out, boot)?;
         if let Some(script) = &spec.initrd_secrets
             && let Some(uri) = self.initrd_secrets(script, &spec.toplevel, title)?
diff --git a/pkgs/by-name/li/limine-install-ng/src/tests.rs b/pkgs/by-name/li/limine-install-ng/src/tests.rs
index af012e9fab32..3cebc1017e0c 100644
--- a/pkgs/by-name/li/limine-install-ng/src/tests.rs
+++ b/pkgs/by-name/li/limine-install-ng/src/tests.rs
@@ -1,5 +1,5 @@
 //! Installs into a temporary directory, covering what the NixOS tests do not reach: Xen,
-//! initrd secrets, extra initrds, extra profiles and removing stale files.
+//! initrd secrets, extra initrds, devicetrees, extra profiles and removing stale files.
 
 use std::ffi::CString;
 use std::fs;
@@ -52,6 +52,8 @@ fn installs_and_reinstalls() {
         [
             "efi/boot/BOOTX64.EFI",
             "efi/memtest/memtest.efi",
+            "limine/dtbs/ccc-dtbs-vendor-board.dtb",
+            "limine/dtbs/ddd-dtbs-vendor-board.dtb",
             "limine/kernels/aaa-initrd-initrd",
             "limine/kernels/aaa-linux-bzImage",
             "limine/kernels/bbb-linux-bzImage",
@@ -75,6 +77,8 @@ fn installs_and_reinstalls() {
         )
     );
     assert_eq!(read("limine/kernels/sys2-secrets"), "secret\n");
+    assert_eq!(read("limine/dtbs/ccc-dtbs-vendor-board.dtb"), "dtb a");
+    assert_eq!(read("limine/dtbs/ddd-dtbs-vendor-board.dtb"), "dtb b");
     let secrets_mode = fs::metadata(boot.join("limine/kernels/sys2-secrets"))
         .unwrap()
         .permissions()
@@ -123,6 +127,9 @@ fn populate(base: &Path) {
     write(&path("store/aaa-initrd/initrd"), "initrd a");
     write(&path("store/bbb-linux/bzImage"), "kernel b");
     write(&path("store/www-wallpaper/wall.png"), "wallpaper");
+    // Both at the same path in their package, as devicetree blobs below a vendor directory are.
+    write(&path("store/ccc-dtbs/vendor/board.dtb"), "dtb a");
+    write(&path("store/ddd-dtbs/vendor/board.dtb"), "dtb b");
     write(
         &path("store/lim-limine/share/limine/BOOTX64.EFI"),
         "limine efi",
@@ -148,6 +155,9 @@ fn populate(base: &Path) {
         Some(&store_path("aaa-initrd/initrd")),
     );
     sys1["org.nixos.specialisation.v1"] = json!({ "other": other });
+    // Built with systemd-boot, which recorded the blob in its own extension.
+    sys1["org.nixos.systemd-boot"] =
+        json!({ "sortKey": "nixos", "devicetree": store_path("ccc-dtbs/vendor/board.dtb") });
     let mut sys2 = boot_json(
         &store_path("sys2"),
         "sys2-label",
@@ -158,6 +168,7 @@ fn populate(base: &Path) {
     spec["kernelParams"] = json!(["quiet"]);
     spec["initrdSecrets"] = json!(secrets_script);
     sys2["org.nixos.extra-initrd.v1"] = json!({ "paths": ["extra/initrd"] });
+    sys2["org.nixos.limine"] = json!({ "devicetree": store_path("ddd-dtbs/vendor/board.dtb") });
     sys2["org.xenproject.bootspec.v2"] = json!({
         "efiPath": store_path("xxx-xen/xen.efi"),
         "multibootPath": store_path("xxx-xen/xen.gz"),
@@ -204,6 +215,7 @@ fn expected_conf(store: &Path) -> String {
 protocol: linux
 kernel_path: boot():/limine/kernels/aaa-linux-bzImage
 cmdline: init={store}/sys1/init
+dtb_path: boot():/limine/dtbs/ccc-dtbs-vendor-board.dtb
 module_path: boot():/limine/kernels/aaa-initrd-initrd"
     );
     let other = format!(
@@ -217,6 +229,7 @@ cmdline: init={store}/sys1-other/init"
 protocol: linux
 kernel_path: boot():/limine/kernels/bbb-linux-bzImage
 cmdline: init={store}/sys2/init quiet
+dtb_path: boot():/limine/dtbs/ddd-dtbs-vendor-board.dtb
 module_path: boot():/limine/kernels/aaa-initrd-initrd
 module_path: boot():/extra/initrd
 module_path: boot():/limine/kernels/sys2-secrets"

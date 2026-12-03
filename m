From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] nixos/limine: name installed files after their whole store path
Date: Thu, 03 Dec 2026 09:45:19 +0000
Message-ID: <597007.patch.edebae84d729@nixpkgs.nixlore.dev>
In-Reply-To: <597007@nixpkgs.nixlore.dev>
References: <597007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597007/commits/edebae84d7296a13018da772b4931d90898f5d63
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Opus 5.5
---
 .../boot/loader/limine/limine-install.py      |  4 ++
 .../system/boot/loader/limine/limine.nix      |  1 +
 .../li/limine-install-ng/src/config.rs        |  1 +
 .../li/limine-install-ng/src/install/files.rs | 40 +++++++++++++++----
 .../li/limine-install-ng/src/install/mod.rs   |  6 ++-
 .../by-name/li/limine-install-ng/src/tests.rs |  1 +
 6 files changed, 45 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/system/boot/loader/limine/limine-install.py b/nixos/modules/system/boot/loader/limine/limine-install.py
index 65d6a1ca434f..6b8ef66860d0 100644
--- a/nixos/modules/system/boot/loader/limine/limine-install.py
+++ b/nixos/modules/system/boot/loader/limine/limine-install.py
@@ -115,6 +115,10 @@ def is_fs_type_supported(fs_type: str) -> bool:
 
 
 def get_dest_file(path: str) -> str:
+    store_dir = str(config("storeDir"))
+    if path.startswith(store_dir + "/"):
+        return os.path.relpath(path, store_dir).replace("/", "-")
+
     package_id = os.path.basename(os.path.dirname(path))
     suffix = os.path.basename(path)
     return f"{package_id}-{suffix}"
diff --git a/nixos/modules/system/boot/loader/limine/limine.nix b/nixos/modules/system/boot/loader/limine/limine.nix
index 26cb86dfc619..a75fb146403e 100644
--- a/nixos/modules/system/boot/loader/limine/limine.nix
+++ b/nixos/modules/system/boot/loader/limine/limine.nix
@@ -57,6 +57,7 @@ let
         else
           null;
       liminePath = cfg.package;
+      inherit (builtins) storeDir;
       efiMountPoint = efi.efiSysMountPoint;
       fileSystems = config.fileSystems;
       luksDevices = builtins.attrNames config.boot.initrd.luks.devices;
diff --git a/pkgs/by-name/li/limine-install-ng/src/config.rs b/pkgs/by-name/li/limine-install-ng/src/config.rs
index 83f85750132a..1a9ebbc9ac3c 100644
--- a/pkgs/by-name/li/limine-install-ng/src/config.rs
+++ b/pkgs/by-name/li/limine-install-ng/src/config.rs
@@ -17,6 +17,7 @@ pub struct InstallConfig {
     pub global_config: String,
     pub wallpapers: Vec<PathBuf>,
     pub limine_path: PathBuf,
+    pub store_dir: PathBuf,
     pub efi_boot_mgr_path: Option<PathBuf>,
     pub efi_mount_point: PathBuf,
     pub file_systems: BTreeMap<String, FileSystem>,
diff --git a/pkgs/by-name/li/limine-install-ng/src/install/files.rs b/pkgs/by-name/li/limine-install-ng/src/install/files.rs
index 04e0d2fe706e..d36d4d65f630 100644
--- a/pkgs/by-name/li/limine-install-ng/src/install/files.rs
+++ b/pkgs/by-name/li/limine-install-ng/src/install/files.rs
@@ -9,6 +9,7 @@ use blake2::{Blake2b512, Digest};
 
 pub(super) struct BootFiles {
     install_dir: PathBuf,
+    store_dir: PathBuf,
     validate_checksums: bool,
     /// Existing files below `install_dir` that have not been reused or written in this run.
     unused_files: HashSet<PathBuf>,
@@ -17,7 +18,11 @@ pub(super) struct BootFiles {
 }
 
 impl BootFiles {
-    pub(super) fn new(install_dir: PathBuf, validate_checksums: bool) -> Result<Self> {
+    pub(super) fn new(
+        install_dir: PathBuf,
+        store_dir: PathBuf,
+        validate_checksums: bool,
+    ) -> Result<Self> {
         let mut unused_files = HashSet::new();
         if install_dir.exists() {
             collect_files(&install_dir, &mut unused_files)?;
@@ -37,6 +42,7 @@ impl BootFiles {
 
         Ok(BootFiles {
             install_dir,
+            store_dir,
             validate_checksums,
             unused_files,
             checksums: HashMap::new(),
@@ -49,7 +55,9 @@ impl BootFiles {
 
     /// Where `source` is installed below `target`, named uniquely after its store path.
     pub(super) fn dest_path(&self, source: &Path, target: &str) -> PathBuf {
-        self.install_dir.join(target).join(dest_file_name(source))
+        self.install_dir
+            .join(target)
+            .join(dest_file_name(&self.store_dir, source))
     }
 
     /// Installs `source` below `target` unless present, and returns its `boot():` URI.
@@ -60,7 +68,8 @@ impl BootFiles {
         } else {
             self.copy_file(source, &dest)?;
         }
-        self.path_uri(source, &Path::new(target).join(dest_file_name(source)))
+        let relative = Path::new(target).join(dest_file_name(&self.store_dir, source));
+        self.path_uri(source, &relative)
     }
 
     /// The `boot():` URI of `relative` in the install directory, checksummed by `source`.
@@ -137,8 +146,16 @@ fn collect_files(dir: &Path, files: &mut HashSet<PathBuf>) -> Result<()> {
     Ok(())
 }
 
-/// `<package>-<file>`, e.g. `…-linux-6.12/bzImage` becomes `…-linux-6.12-bzImage`.
-fn dest_file_name(source: &Path) -> String {
+/// `source` relative to the store with `/` replaced by `-`, e.g. `…-linux-6.12/bzImage` becomes
+/// `…-linux-6.12-bzImage`. Outside the store, only the parent directory names it.
+fn dest_file_name(store_dir: &Path, source: &Path) -> String {
+    if let Ok(relative) = source.strip_prefix(store_dir) {
+        let components: Vec<_> = relative
+            .components()
+            .map(|component| component.as_os_str().to_string_lossy())
+            .collect();
+        return components.join("-");
+    }
     let package = source.parent().map(file_name).unwrap_or_default();
     format!("{package}-{}", file_name(source))
 }
@@ -179,11 +196,20 @@ mod tests {
     use super::*;
 
     #[test]
-    fn names_files_after_their_package() {
+    fn names_files_after_their_store_path() {
+        let store = Path::new("/nix/store");
         assert_eq!(
-            dest_file_name(Path::new("/nix/store/abc-linux-6.12/bzImage")),
+            dest_file_name(store, Path::new("/nix/store/abc-linux-6.12/bzImage")),
             "abc-linux-6.12-bzImage"
         );
+        assert_eq!(
+            dest_file_name(store, Path::new("/nix/store/abc-dtbs/qcom/board.dtb")),
+            "abc-dtbs-qcom-board.dtb"
+        );
+        assert_eq!(
+            dest_file_name(store, Path::new("/etc/wallpapers/wall.png")),
+            "wallpapers-wall.png"
+        );
     }
 
     #[test]
diff --git a/pkgs/by-name/li/limine-install-ng/src/install/mod.rs b/pkgs/by-name/li/limine-install-ng/src/install/mod.rs
index 8bdd389df5e8..8cc7b5c2987c 100644
--- a/pkgs/by-name/li/limine-install-ng/src/install/mod.rs
+++ b/pkgs/by-name/li/limine-install-ng/src/install/mod.rs
@@ -18,7 +18,11 @@ pub fn install(config: &InstallConfig, profiles_dir: &Path, current_system: &Pat
     let install_dir = install_dir(config)?;
     secure_boot::ensure_keys_present(config)?;
 
-    let mut files = BootFiles::new(install_dir, config.validate_checksums)?;
+    let mut files = BootFiles::new(
+        install_dir,
+        config.store_dir.clone(),
+        config.validate_checksums,
+    )?;
     let limine_conf = conf::render(config, &mut files, profiles_dir, current_system)?;
     files.write_limine_conf(&limine_conf)?;
 
diff --git a/pkgs/by-name/li/limine-install-ng/src/tests.rs b/pkgs/by-name/li/limine-install-ng/src/tests.rs
index 5df28fdefd1f..af012e9fab32 100644
--- a/pkgs/by-name/li/limine-install-ng/src/tests.rs
+++ b/pkgs/by-name/li/limine-install-ng/src/tests.rs
@@ -297,6 +297,7 @@ term_margin: 4
 ",
         "wallpapers": [path("store/www-wallpaper/wall.png")],
         "liminePath": path("store/lim-limine"),
+        "storeDir": path("store"),
         "efiBootMgrPath": null,
         "efiMountPoint": path("boot"),
         "fileSystems": {},

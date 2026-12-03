From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] nixos/limine: refuse to install different files under the same name
Date: Thu, 03 Dec 2026 09:45:24 +0000
Message-ID: <597007.patch.09c78350f5f1@nixpkgs.nixlore.dev>
In-Reply-To: <597007@nixpkgs.nixlore.dev>
References: <597007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597007/commits/09c78350f5f198edce9a021f4df1cfe78b8c2fbd
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Opus 5.5
---
 .../boot/loader/limine/limine-install.py      |  8 +++--
 .../li/limine-install-ng/src/install/conf.rs  |  9 ++++--
 .../li/limine-install-ng/src/install/files.rs | 30 +++++++++++++++----
 .../by-name/li/limine-install-ng/src/tests.rs | 15 ++++++++++
 4 files changed, 51 insertions(+), 11 deletions(-)

diff --git a/nixos/modules/system/boot/loader/limine/limine-install.py b/nixos/modules/system/boot/loader/limine/limine-install.py
index 66b3be0557d6..3f3cb78ddaff 100644
--- a/nixos/modules/system/boot/loader/limine/limine-install.py
+++ b/nixos/modules/system/boot/loader/limine/limine-install.py
@@ -49,6 +49,7 @@ libc = CDLL("libc.so.6")
 limine_install_dir: Optional[str] = None
 can_use_direct_paths = False
 paths: Dict[str, bool] = {}
+dest_sources: dict[str, str] = {}
 entry_payloads: dict[str, str] = {}
 
 
@@ -126,8 +127,11 @@ def get_dest_file(path: str) -> str:
 
 
 def get_dest_path(path: str, target: str) -> str:
-    dest_file = get_dest_file(path)
-    return os.path.join(str(limine_install_dir), target, dest_file)
+    dest_path = os.path.join(str(limine_install_dir), target, get_dest_file(path))
+    source = dest_sources.setdefault(dest_path, path)
+    if source != path:
+        raise Exception(f"{source} and {path} would both be installed as {dest_path}")
+    return dest_path
 
 
 def get_copied_path_uri(path: str, target: str) -> str:
diff --git a/pkgs/by-name/li/limine-install-ng/src/install/conf.rs b/pkgs/by-name/li/limine-install-ng/src/install/conf.rs
index 9f5dba5d38f5..6a840a8f4c74 100644
--- a/pkgs/by-name/li/limine-install-ng/src/install/conf.rs
+++ b/pkgs/by-name/li/limine-install-ng/src/install/conf.rs
@@ -313,17 +313,20 @@ impl Renderer<'_> {
         if !xen.params.is_empty() {
             writeln!(cfg, "options={}", join_params(&xen.params))?;
         }
-        let kernel = self.files.dest_path(spec.kernel.as_ref(), target);
+        let kernel = self.files.dest_path(spec.kernel.as_ref(), target)?;
         self.files.copy_file(spec.kernel.as_ref(), &kernel)?;
         writeln!(cfg, "kernel={} {}", file_name(&kernel), spec.cmdline())?;
         if let Some(initrd) = &spec.initrd {
-            let dest = self.files.dest_path(initrd.as_ref(), target);
+            let dest = self.files.dest_path(initrd.as_ref(), target)?;
             self.files.copy_file(initrd.as_ref(), &dest)?;
             writeln!(cfg, "ramdisk={}", file_name(&dest))?;
         }
 
         // Xen's EFI binary reads the configuration named after itself.
-        let cfg_path = self.files.dest_path(efi_path, target).with_extension("cfg");
+        let cfg_path = self
+            .files
+            .dest_path(efi_path, target)?
+            .with_extension("cfg");
         self.files.write_file(&cfg_path, cfg)?;
         Ok(uri)
     }
diff --git a/pkgs/by-name/li/limine-install-ng/src/install/files.rs b/pkgs/by-name/li/limine-install-ng/src/install/files.rs
index 33619ff18095..e60bd279942a 100644
--- a/pkgs/by-name/li/limine-install-ng/src/install/files.rs
+++ b/pkgs/by-name/li/limine-install-ng/src/install/files.rs
@@ -1,10 +1,11 @@
+use std::collections::hash_map::Entry;
 use std::collections::{HashMap, HashSet};
 use std::fmt::Write as _;
 use std::fs::{self, File};
 use std::io::{self, Write};
 use std::path::{Path, PathBuf};
 
-use anyhow::{Context, Result};
+use anyhow::{Context, Result, bail};
 use blake2::{Blake2b512, Digest};
 
 pub(super) struct BootFiles {
@@ -15,6 +16,8 @@ pub(super) struct BootFiles {
     unused_files: HashSet<PathBuf>,
     /// `BLAKE2b` checksums by source, as generations mostly share their kernels and initrds.
     checksums: HashMap<PathBuf, String>,
+    /// Sources by destination, as different sources can map to the same name.
+    sources: HashMap<PathBuf, PathBuf>,
 }
 
 impl BootFiles {
@@ -46,6 +49,7 @@ impl BootFiles {
             validate_checksums,
             unused_files,
             checksums: HashMap::new(),
+            sources: HashMap::new(),
         })
     }
 
@@ -53,16 +57,30 @@ impl BootFiles {
         &self.install_dir
     }
 
-    /// Where `source` is installed below `target`, named uniquely after its store path.
-    pub(super) fn dest_path(&self, source: &Path, target: &str) -> PathBuf {
-        self.install_dir
+    /// Where `source` is installed below `target`, named after its path.
+    pub(super) fn dest_path(&mut self, source: &Path, target: &str) -> Result<PathBuf> {
+        let dest = self
+            .install_dir
             .join(target)
-            .join(dest_file_name(&self.store_dir, source))
+            .join(dest_file_name(&self.store_dir, source));
+        match self.sources.entry(dest.clone()) {
+            Entry::Occupied(entry) if entry.get() != source => bail!(
+                "{} and {} would both be installed as {}",
+                entry.get().display(),
+                source.display(),
+                dest.display()
+            ),
+            Entry::Occupied(_) => {}
+            Entry::Vacant(entry) => {
+                entry.insert(source.to_owned());
+            }
+        }
+        Ok(dest)
     }
 
     /// Installs `source` below `target`, and returns its `boot():` URI.
     pub(super) fn copied_path_uri(&mut self, source: &Path, target: &str) -> Result<String> {
-        let dest = self.dest_path(source, target);
+        let dest = self.dest_path(source, target)?;
         // Files in the store never change, unlike files outside of it.
         if source.starts_with(&self.store_dir) && dest.exists() {
             self.unused_files.remove(&dest);
diff --git a/pkgs/by-name/li/limine-install-ng/src/tests.rs b/pkgs/by-name/li/limine-install-ng/src/tests.rs
index 9ad87b452a3a..080691590636 100644
--- a/pkgs/by-name/li/limine-install-ng/src/tests.rs
+++ b/pkgs/by-name/li/limine-install-ng/src/tests.rs
@@ -119,6 +119,19 @@ fn installs_and_reinstalls() {
     let references = conf.lines().filter(|line| line.contains("boot():/limine/"));
     assert!(references.clone().all(|line| line.contains('#')), "{conf}");
 
+    // Different files that would get the same name are refused.
+    let clashing = config(json!({
+        "wallpapers": [
+            base.join("store/eee-wallpapers/a/b-c"),
+            base.join("store/eee-wallpapers/a-b/c"),
+        ],
+    }));
+    let error = install::install(&clashing, &profiles, &base.join("store/sys2")).unwrap_err();
+    assert!(
+        format!("{error:#}").contains("would both be installed as"),
+        "{error:#}"
+    );
+
     // Only the newest generation of each profile is kept.
     let conf = install(&config(json!({ "maxGenerations": 1 })));
     assert!(!conf.contains(&t1), "{conf}");
@@ -138,6 +151,8 @@ fn populate(base: &Path) {
     write(&path("store/aaa-initrd/initrd"), "initrd a");
     write(&path("store/bbb-linux/bzImage"), "kernel b");
     write(&path("store/www-wallpaper/wall.png"), "wallpaper");
+    write(&path("store/eee-wallpapers/a/b-c"), "wallpaper b-c");
+    write(&path("store/eee-wallpapers/a-b/c"), "wallpaper c");
     // Both at the same path in their package, as devicetree blobs below a vendor directory are.
     write(&path("store/ccc-dtbs/vendor/board.dtb"), "dtb a");
     write(&path("store/ddd-dtbs/vendor/board.dtb"), "dtb b");

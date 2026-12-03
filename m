From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] nixos/limine: copy files outside the store on every installation
Date: Thu, 03 Dec 2026 09:45:22 +0000
Message-ID: <597007.patch.749951f9d6b7@nixpkgs.nixlore.dev>
In-Reply-To: <597007@nixpkgs.nixlore.dev>
References: <597007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597007/commits/749951f9d6b71e9b2f67a80df8b32349a5f0f4bd
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Opus 5.5
---
 .../boot/loader/limine/limine-install.py      | 56 ++++++++-----------
 .../li/limine-install-ng/src/install/files.rs | 29 +++++-----
 .../by-name/li/limine-install-ng/src/tests.rs | 11 ++++
 3 files changed, 49 insertions(+), 47 deletions(-)

diff --git a/nixos/modules/system/boot/loader/limine/limine-install.py b/nixos/modules/system/boot/loader/limine/limine-install.py
index 4eca73e62b2f..66b3be0557d6 100644
--- a/nixos/modules/system/boot/loader/limine/limine-install.py
+++ b/nixos/modules/system/boot/loader/limine/limine-install.py
@@ -115,14 +115,14 @@ def is_fs_type_supported(fs_type: str) -> bool:
     return fs_type.startswith("vfat")
 
 
-def get_dest_file(path: str) -> str:
-    store_dir = str(config("storeDir"))
-    if path.startswith(store_dir + "/"):
-        return os.path.relpath(path, store_dir).replace("/", "-")
+def is_in_store(path: str) -> bool:
+    return path.startswith(str(config("storeDir")) + "/")
+
 
-    package_id = os.path.basename(os.path.dirname(path))
-    suffix = os.path.basename(path)
-    return f"{package_id}-{suffix}"
+def get_dest_file(path: str) -> str:
+    """`path` relative to the store, or to `/` outside it, with `/` replaced by `-`."""
+    base = str(config("storeDir")) if is_in_store(path) else "/"
+    return os.path.relpath(path, base).replace("/", "-")
 
 
 def get_dest_path(path: str, target: str) -> str:
@@ -131,39 +131,26 @@ def get_dest_path(path: str, target: str) -> str:
 
 
 def get_copied_path_uri(path: str, target: str) -> str:
-    result = ""
-
-    dest_file = get_dest_file(path)
     dest_path = get_dest_path(path, target)
 
-    if not os.path.exists(dest_path):
-        copy_file(path, dest_path)
-    else:
+    # Files in the store never change, unlike files outside of it.
+    if is_in_store(path) and os.path.exists(dest_path):
         paths[dest_path] = True
+    else:
+        copy_file(path, dest_path)
 
-    path_with_prefix = os.path.join("/limine", target, dest_file)
-    result = f"boot():{path_with_prefix}"
-
-    if config("validateChecksums"):
-        with open(path, "rb") as file:
-            b2sum = hashlib.blake2b()
-            b2sum.update(file.read())
-
-            result += f"#{b2sum.hexdigest()}"
-
-    return result
+    return get_path_uri(path, os.path.join(target, get_dest_file(path)))
 
 
-def get_path_uri(path: str) -> str:
-    return get_copied_path_uri(path, "")
+def get_path_uri(source: str, relative: str) -> str:
+    """The `boot():` URI of `relative` in the install directory, checksummed by `source`."""
+    result = "boot():" + os.path.join("/limine", relative)
 
+    if config("validateChecksums"):
+        with open(source, "rb") as file:
+            result += "#" + hashlib.blake2b(file.read()).hexdigest()
 
-def get_file_uri(
-    profile: str, gen: Optional[str], spec: Optional[str], name: str
-) -> str:
-    gen_path = get_system_path(profile, gen, spec)
-    path_in_store = os.path.realpath(os.path.join(gen_path, name))
-    return get_path_uri(path_in_store)
+    return result
 
 
 def get_kernel_uri(kernel_path: str) -> str:
@@ -371,7 +358,10 @@ def config_entry_payload(bootspec: BootSpec, label: str) -> str:
         if os.path.exists(initrd_secrets_path_temp):
             copy_file(initrd_secrets_path_temp, initrd_secrets_path)
             os.unlink(initrd_secrets_path_temp)
-            entry += "module_path: " + get_kernel_uri(initrd_secrets_path) + "\n"
+            relative = os.path.join("kernels", os.path.basename(initrd_secrets_path))
+            entry += (
+                "module_path: " + get_path_uri(initrd_secrets_path, relative) + "\n"
+            )
 
         os.umask(old_umask)
     entry_payloads[bootspec.toplevel] = entry
diff --git a/pkgs/by-name/li/limine-install-ng/src/install/files.rs b/pkgs/by-name/li/limine-install-ng/src/install/files.rs
index d36d4d65f630..33619ff18095 100644
--- a/pkgs/by-name/li/limine-install-ng/src/install/files.rs
+++ b/pkgs/by-name/li/limine-install-ng/src/install/files.rs
@@ -60,10 +60,11 @@ impl BootFiles {
             .join(dest_file_name(&self.store_dir, source))
     }
 
-    /// Installs `source` below `target` unless present, and returns its `boot():` URI.
+    /// Installs `source` below `target`, and returns its `boot():` URI.
     pub(super) fn copied_path_uri(&mut self, source: &Path, target: &str) -> Result<String> {
         let dest = self.dest_path(source, target);
-        if dest.exists() {
+        // Files in the store never change, unlike files outside of it.
+        if source.starts_with(&self.store_dir) && dest.exists() {
             self.unused_files.remove(&dest);
         } else {
             self.copy_file(source, &dest)?;
@@ -146,18 +147,18 @@ fn collect_files(dir: &Path, files: &mut HashSet<PathBuf>) -> Result<()> {
     Ok(())
 }
 
-/// `source` relative to the store with `/` replaced by `-`, e.g. `…-linux-6.12/bzImage` becomes
-/// `…-linux-6.12-bzImage`. Outside the store, only the parent directory names it.
+/// `source` relative to the store, or to `/` outside it, with `/` replaced by `-`, e.g.
+/// `…-linux-6.12/bzImage` becomes `…-linux-6.12-bzImage`.
 fn dest_file_name(store_dir: &Path, source: &Path) -> String {
-    if let Ok(relative) = source.strip_prefix(store_dir) {
-        let components: Vec<_> = relative
-            .components()
-            .map(|component| component.as_os_str().to_string_lossy())
-            .collect();
-        return components.join("-");
-    }
-    let package = source.parent().map(file_name).unwrap_or_default();
-    format!("{package}-{}", file_name(source))
+    let relative = source
+        .strip_prefix(store_dir)
+        .or_else(|_| source.strip_prefix("/"))
+        .unwrap_or(source);
+    let components: Vec<_> = relative
+        .components()
+        .map(|component| component.as_os_str().to_string_lossy())
+        .collect();
+    components.join("-")
 }
 
 pub(super) fn file_name(path: &Path) -> String {
@@ -208,7 +209,7 @@ mod tests {
         );
         assert_eq!(
             dest_file_name(store, Path::new("/etc/wallpapers/wall.png")),
-            "wallpapers-wall.png"
+            "etc-wallpapers-wall.png"
         );
     }
 
diff --git a/pkgs/by-name/li/limine-install-ng/src/tests.rs b/pkgs/by-name/li/limine-install-ng/src/tests.rs
index 3cebc1017e0c..9ad87b452a3a 100644
--- a/pkgs/by-name/li/limine-install-ng/src/tests.rs
+++ b/pkgs/by-name/li/limine-install-ng/src/tests.rs
@@ -93,6 +93,17 @@ fn installs_and_reinstalls() {
     assert_eq!(install(&config(json!({}))), conf);
     assert_eq!(self::files(&boot), files);
 
+    // Files outside the store can change, so every installation copies them again.
+    let wallpaper = base.join("etc/wall.png");
+    let name = wallpaper.strip_prefix("/").unwrap().display().to_string();
+    let installed = format!("limine/wallpapers/{}", name.replace('/', "-"));
+    let outside = json!({ "wallpapers": [wallpaper] });
+    write(&wallpaper, "old");
+    install(&config(outside.clone()));
+    write(&wallpaper, "new");
+    install(&config(outside));
+    assert_eq!(read(&installed), "new");
+
     // Every installed file is checksummed by its source.
     let conf = install(&config(json!({ "validateChecksums": true })));
     let kernel = blake2b(&b"kernel b"[..]).unwrap();

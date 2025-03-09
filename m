From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux_6_12: patch to fix build with Rust 1.85
Date: Sun, 09 Mar 2025 12:52:20 +0000
Message-ID: <388427.patch.c5d327cc9732@nixpkgs.nixlore.dev>
In-Reply-To: <388427@nixpkgs.nixlore.dev>
References: <388427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388427/commits/c5d327cc9732d5303eaef084b25ebed8f76881e5
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linux/kernel/linux-612-rust-185.patch           | 13 +++++++++++++
 pkgs/os-specific/linux/kernel/patches.nix           |  5 +++++
 pkgs/top-level/linux-kernels.nix                    |  1 +
 3 files changed, 19 insertions(+)
 create mode 100644 pkgs/os-specific/linux/kernel/linux-612-rust-185.patch

diff --git a/pkgs/os-specific/linux/kernel/linux-612-rust-185.patch b/pkgs/os-specific/linux/kernel/linux-612-rust-185.patch
new file mode 100644
index 000000000000..b858f274d3ee
--- /dev/null
+++ b/pkgs/os-specific/linux/kernel/linux-612-rust-185.patch
@@ -0,0 +1,13 @@
+diff --git a/drivers/gpu/drm/drm_panic_qr.rs b/drivers/gpu/drm/drm_panic_qr.rs
+index 447740d79d3d..da405d18d8a8 100644
+--- a/drivers/gpu/drm/drm_panic_qr.rs
++++ b/drivers/gpu/drm/drm_panic_qr.rs
+@@ -931,7 +931,7 @@ fn draw_all(&mut self, data: impl Iterator<Item = u8>) {
+ /// They must remain valid for the duration of the function call.
+ #[no_mangle]
+ pub unsafe extern "C" fn drm_panic_qr_generate(
+-    url: *const i8,
++    url: *const core::ffi::c_char,
+     data: *mut u8,
+     data_len: usize,
+     data_size: usize,
diff --git a/pkgs/os-specific/linux/kernel/patches.nix b/pkgs/os-specific/linux/kernel/patches.nix
index ddda525e70b0..a39070c4a6c2 100644
--- a/pkgs/os-specific/linux/kernel/patches.nix
+++ b/pkgs/os-specific/linux/kernel/patches.nix
@@ -76,4 +76,9 @@
     name = "export-rt-sched-migrate";
     patch = ./export-rt-sched-migrate.patch;
   };
+
+  linux-612-rust-185 = {
+    name = "linux-612-rust-185";
+    patch = ./linux-612-rust-185.patch;
+  };
 }
diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index d66f9dd5c4ac..5d207580bfce 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -194,6 +194,7 @@ in {
       kernelPatches = [
         kernelPatches.bridge_stp_helper
         kernelPatches.request_key_helper
+        kernelPatches.linux-612-rust-185
       ];
     };
 

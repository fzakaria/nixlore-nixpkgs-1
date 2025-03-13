From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] linux_6_12: 6.12.18 -> 6.12.19
Date: Thu, 13 Mar 2025 12:41:04 +0000
Message-ID: <389495.patch.ed88f61013b4@nixpkgs.nixlore.dev>
In-Reply-To: <389495@nixpkgs.nixlore.dev>
References: <389495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389495/commits/ed88f61013b4144bf11309f62498159406d5beab
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/kernels-org.json      |  4 ++--
 .../linux/kernel/linux-612-rust-185.patch           | 13 -------------
 pkgs/os-specific/linux/kernel/patches.nix           |  5 -----
 pkgs/top-level/linux-kernels.nix                    |  1 -
 4 files changed, 2 insertions(+), 21 deletions(-)
 delete mode 100644 pkgs/os-specific/linux/kernel/linux-612-rust-185.patch

diff --git a/pkgs/os-specific/linux/kernel/kernels-org.json b/pkgs/os-specific/linux/kernel/kernels-org.json
index 864dbe02bfd9..90537396c1be 100644
--- a/pkgs/os-specific/linux/kernel/kernels-org.json
+++ b/pkgs/os-specific/linux/kernel/kernels-org.json
@@ -28,8 +28,8 @@
         "hash": "sha256:1z2913y38clnlmhvwj49h7p4pic24s4d8np7nmd4lk7m2xz8w532"
     },
     "6.12": {
-        "version": "6.12.18",
-        "hash": "sha256:0kclzrvq0k18i7iqrsjn0p9xdnhih6rks80j05qmg7lxysjh5fdy"
+        "version": "6.12.19",
+        "hash": "sha256:0cb5ri6xsd9fyf0s48xrrsbhqzbgjd0iddnid6qk8i60prbz0fyp"
     },
     "6.13": {
         "version": "6.13.7",
diff --git a/pkgs/os-specific/linux/kernel/linux-612-rust-185.patch b/pkgs/os-specific/linux/kernel/linux-612-rust-185.patch
deleted file mode 100644
index b858f274d3ee..000000000000
--- a/pkgs/os-specific/linux/kernel/linux-612-rust-185.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/drivers/gpu/drm/drm_panic_qr.rs b/drivers/gpu/drm/drm_panic_qr.rs
-index 447740d79d3d..da405d18d8a8 100644
---- a/drivers/gpu/drm/drm_panic_qr.rs
-+++ b/drivers/gpu/drm/drm_panic_qr.rs
-@@ -931,7 +931,7 @@ fn draw_all(&mut self, data: impl Iterator<Item = u8>) {
- /// They must remain valid for the duration of the function call.
- #[no_mangle]
- pub unsafe extern "C" fn drm_panic_qr_generate(
--    url: *const i8,
-+    url: *const core::ffi::c_char,
-     data: *mut u8,
-     data_len: usize,
-     data_size: usize,
diff --git a/pkgs/os-specific/linux/kernel/patches.nix b/pkgs/os-specific/linux/kernel/patches.nix
index a39070c4a6c2..ddda525e70b0 100644
--- a/pkgs/os-specific/linux/kernel/patches.nix
+++ b/pkgs/os-specific/linux/kernel/patches.nix
@@ -76,9 +76,4 @@
     name = "export-rt-sched-migrate";
     patch = ./export-rt-sched-migrate.patch;
   };
-
-  linux-612-rust-185 = {
-    name = "linux-612-rust-185";
-    patch = ./linux-612-rust-185.patch;
-  };
 }
diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index db1c98f732eb..4ab5d5f854ca 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -194,7 +194,6 @@ in {
       kernelPatches = [
         kernelPatches.bridge_stp_helper
         kernelPatches.request_key_helper
-        kernelPatches.linux-612-rust-185
       ];
     };
 

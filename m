From: "500InternalError" <ll525525@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux-g14: init at 6.10.9
Date: Thu, 12 Sep 2024 08:04:31 +0000
Message-ID: <341338.patch.eb9ef11b6390@nixpkgs.nixlore.dev>
In-Reply-To: <341338@nixpkgs.nixlore.dev>
References: <341338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341338/commits/eb9ef11b63909718806df3aa1f40a50c2ac9275d
X-GitHub-Login: 500InternalError
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/g14-kernel.nix | 51 ++++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100644 pkgs/os-specific/linux/kernel/g14-kernel.nix

diff --git a/pkgs/os-specific/linux/kernel/g14-kernel.nix b/pkgs/os-specific/linux/kernel/g14-kernel.nix
new file mode 100644
index 000000000000..ae9ffe667850
--- /dev/null
+++ b/pkgs/os-specific/linux/kernel/g14-kernel.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  fetchurl,
+  buildLinux,
+  ...
+}@args:
+
+let
+  version = "6.10.9";
+in
+buildLinux (
+  args
+  // {
+    inherit version;
+    pname = "linux-g14";
+    modDirVersion = version;
+    src = fetchurl {
+      url = "mirror://kernel/linux/kernel/v${lib.versions.major version}.x/linux-${version}.tar.xz";
+      hash = "sha256:0n385x7hc5pqxiiy26ampgzf56wqfvydg70va27xrhm7w1q9nj54";
+    };
+    kernelPatches =
+      let
+        g14-patch = {
+          name = "g14";
+          patch = fetchurl {
+            url = "https://gitlab.com/asus-linux/fedora-kernel/-/raw/rog-6.10/asus-patch-series.patch";
+            hash = "sha256-e296MVs/xJRN+gXzRKluxj8kKR8//GpFdxRfQLpdJj8=";
+          };
+        };
+        amdgpu-cleared-vram-for-GEM-allocations-patch = {
+          name = "amdgpu-cleared-vram-for-GEM-allocations";
+          patch = fetchurl {
+            url = "https://gitlab.freedesktop.org/agd5f/linux/-/commit/4de34b04783628f14614badb0a1aa67ce3fcef5d.patch";
+            hash = "sha256-fJcMwupXQ74aoeC2tr4KdUZpkv1qaXUZAn7cbqgBLJw=";
+          };
+        };
+      in
+      [
+        g14-patch
+        amdgpu-cleared-vram-for-GEM-allocations-patch
+      ];
+    structuredExtraConfig = with lib.kernel; {
+      HID_ASUS_ALLY = module;
+      ASUS_ARMOURY = module;
+      ASUS_WMI_BIOS = yes;
+    };
+    extraMeta = {
+      branch = lib.versions.majorMinor version;
+    };
+  }
+)

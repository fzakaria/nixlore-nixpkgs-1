From: "Amadej Kastelic" <amadejkastelic7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] msi-ec-kmods: 0-unstable-2024-11-04 -> 0-unstable-2025-05-17
Date: Sat, 17 May 2025 16:39:06 +0000
Message-ID: <408046.patch.98691088c7db@nixpkgs.nixlore.dev>
In-Reply-To: <408046@nixpkgs.nixlore.dev>
References: <408046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408046/commits/98691088c7db99163e684714c280889822b28632
X-GitHub-Login: amadejkastelic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/msi-ec/default.nix     | 11 ++++--
 .../patches/kernel-string-choices.patch       | 37 +++++++++++++++++++
 2 files changed, 44 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/os-specific/linux/msi-ec/patches/kernel-string-choices.patch

diff --git a/pkgs/os-specific/linux/msi-ec/default.nix b/pkgs/os-specific/linux/msi-ec/default.nix
index f21be652c5ad..9056e6132a92 100644
--- a/pkgs/os-specific/linux/msi-ec/default.nix
+++ b/pkgs/os-specific/linux/msi-ec/default.nix
@@ -9,18 +9,21 @@
 }:
 stdenv.mkDerivation {
   pname = "msi-ec-kmods";
-  version = "0-unstable-2024-11-04";
+  version = "0-unstable-2025-05-17";
 
   src = fetchFromGitHub {
     owner = "BeardOverflow";
     repo = "msi-ec";
-    rev = "be6f7156cd15f6ecf9d48dfcc30cbd1f693916b8";
-    hash = "sha256-gImiP4OaBt80n+qgVnbhd0aS/zW+05o3DzGCw0jq+0g=";
+    rev = "796be9047b13c311ac4cdec33913775f4057f600";
+    hash = "sha256-npJbnWFBVb8TK9ynVD/kXWq2iqO0ACKF4UYsu5mQuok=";
   };
 
   dontMakeSourcesWritable = false;
 
-  patches = [ ./patches/makefile.patch ];
+  patches = [
+    ./patches/makefile.patch
+    ./patches/kernel-string-choices.patch
+  ];
 
   hardeningDisable = [ "pic" ];
 
diff --git a/pkgs/os-specific/linux/msi-ec/patches/kernel-string-choices.patch b/pkgs/os-specific/linux/msi-ec/patches/kernel-string-choices.patch
new file mode 100644
index 000000000000..da55ad77bdef
--- /dev/null
+++ b/pkgs/os-specific/linux/msi-ec/patches/kernel-string-choices.patch
@@ -0,0 +1,37 @@
+--- a/msi-ec.c
++++ b/msi-ec.c
+@@ -38,7 +38,12 @@
+ #include <linux/slab.h>
+ #include <linux/version.h>
+ #include <linux/rtc.h>
+-#include <linux/string_choices.h>
++
++#include <linux/version.h>
++#if LINUX_VERSION_CODE >= KERNEL_VERSION(6,6,0)
++#include <linux/string_choices.h>
++#endif
++
+
+ static DEFINE_MUTEX(ec_set_by_mask_mutex);
+ static DEFINE_MUTEX(ec_unset_by_mask_mutex);
+@@ -1141,6 +1146,20 @@ static struct msi_ec_conf CONF52 __initdata = {
+ 	},
+ };
+
++#if LINUX_VERSION_CODE < KERNEL_VERSION(6,1,0)
++/* Define our own string choice helpers for older kernels */
++static inline const char *str_on_off(bool v)
++{
++    return v ? "on" : "off";
++}
++
++static inline const char *str_yes_no(bool v)
++{
++    return v ? "yes" : "no";
++}
++#endif
++
++
+ static struct msi_ec_conf *CONFIGURATIONS[] __initdata = {
+ 	&CONF0,
+ 	&CONF1,

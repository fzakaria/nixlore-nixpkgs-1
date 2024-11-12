From: =?utf-8?q?Motiejus_Jak=C5=A1tys?= <motiejus@jakstys.lt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kernelPackages.vm-tools: backport a semicolon fix
Date: Tue, 12 Nov 2024 17:39:29 +0000
Message-ID: <355477.patch.a50aa4880545@nixpkgs.nixlore.dev>
In-Reply-To: <355477@nixpkgs.nixlore.dev>
References: <355477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355477/commits/a50aa4880545466c1492328c5dec8e278e322a97
X-GitHub-Login: motiejus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/patches.nix     |  5 +++
 .../linux/kernel/vm-tools-semicolon.patch     | 36 +++++++++++++++++++
 pkgs/top-level/linux-kernels.nix              |  2 ++
 3 files changed, 43 insertions(+)
 create mode 100644 pkgs/os-specific/linux/kernel/vm-tools-semicolon.patch

diff --git a/pkgs/os-specific/linux/kernel/patches.nix b/pkgs/os-specific/linux/kernel/patches.nix
index 9e15991dd635..54c935d0dad4 100644
--- a/pkgs/os-specific/linux/kernel/patches.nix
+++ b/pkgs/os-specific/linux/kernel/patches.nix
@@ -29,6 +29,11 @@
     };
   };
 
+  vm_tools_semicolon =
+    { name = "vm-tools-semicolon";
+      patch = ./vm-tools-semicolon;
+    };
+
   request_key_helper =
     { name = "request-key-helper";
       patch = ./request-key-helper.patch;
diff --git a/pkgs/os-specific/linux/kernel/vm-tools-semicolon.patch b/pkgs/os-specific/linux/kernel/vm-tools-semicolon.patch
new file mode 100644
index 000000000000..5e812abb6b19
--- /dev/null
+++ b/pkgs/os-specific/linux/kernel/vm-tools-semicolon.patch
@@ -0,0 +1,36 @@
+From 2c52c5ce71e7156edd9cba486370e5bab59e3fe3 Mon Sep 17 00:00:00 2001
+From: =?UTF-8?q?Motiejus=20Jak=C5=A1tys?= <motiejus@jakstys.lt>
+Date: Tue, 12 Nov 2024 18:55:23 +0200
+Subject: [PATCH] tools/mm: fix compile error
+MIME-Version: 1.0
+Content-Type: text/plain; charset=UTF-8
+Content-Transfer-Encoding: 8bit
+
+Not much to be said here, add a missing semicolon.
+
+Fixes: ece5897e5a10 ("tools/mm: -Werror fixes in page-types/slabinfo")
+Closes: https://github.com/NixOS/nixpkgs/issues/355369
+Signed-off-by: Motiejus Jakštys <motiejus@jakstys.lt>
+Cc: <stable@vger.kernel.org>
+---
+ tools/mm/page-types.c | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/tools/mm/page-types.c b/tools/mm/page-types.c
+index 6eb17cc1a06c..bcac7ebfb51f 100644
+--- a/tools/mm/page-types.c
++++ b/tools/mm/page-types.c
+@@ -420,7 +420,7 @@ static void show_page(unsigned long voffset, unsigned long offset,
+ 	if (opt_file)
+ 		printf("%lx\t", voffset);
+ 	if (opt_list_cgroup)
+-		printf("@%" PRIu64 "\t", cgroup)
++		printf("@%" PRIu64 "\t", cgroup);
+ 	if (opt_list_mapcnt)
+ 		printf("%" PRIu64 "\t", mapcnt);
+ 
+
+base-commit: 2d5404caa8c7bb5c4e0435f94b28834ae5456623
+-- 
+2.44.2
+
diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index f7ac0ea95cde..9985ba49e7b6 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -170,6 +170,7 @@ in {
       kernelPatches = [
         kernelPatches.bridge_stp_helper
         kernelPatches.request_key_helper
+        kernelPatches.vm_tools_semicolon
       ];
     };
 
@@ -186,6 +187,7 @@ in {
       kernelPatches = [
         kernelPatches.bridge_stp_helper
         kernelPatches.request_key_helper
+        kernelPatches.vm_tools_semicolon
       ];
     };
 

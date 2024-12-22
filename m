From: "Manuel Frischknecht" <manuel.frischknecht@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vendor-reset: fix build on Linux 6.12
Date: Sun, 22 Dec 2024 01:32:52 +0000
Message-ID: <367261.patch.6f402f733481@nixpkgs.nixlore.dev>
In-Reply-To: <367261@nixpkgs.nixlore.dev>
References: <367261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367261/commits/6f402f733481343c0bf4a0656a1110d027dfb5d4
X-GitHub-Login: mfrischknecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`asm/unaligned.h` has been moved to `linux/unaligned.h` since
Linux v. 6.12 [^1]. This has broken the build for `vendor-reset`
on newer versions.

I've opened a PR with the upstream project [^2], but that has been
sitting unmerged on GitHub for a while now, so I decided to add the
fix temporarily using `fetchpatch` in the NixOS module for now.
When it will (hopefully) eventually be merged, we should be able to
remove the patch and just switch to an up-to-date upstream version.

[^1]: https://github.com/torvalds/linux/commit/5f60d5f6bbc12e782fac78110b0ee62698f3b576
[^2]: https://github.com/gnif/vendor-reset/pull/86
---
 .../linux/vendor-reset/default.nix            |  8 +++
 .../vendor-reset/fix-linux-6.12-build.patch   | 56 +++++++++++++++++++
 2 files changed, 64 insertions(+)
 create mode 100644 pkgs/os-specific/linux/vendor-reset/fix-linux-6.12-build.patch

diff --git a/pkgs/os-specific/linux/vendor-reset/default.nix b/pkgs/os-specific/linux/vendor-reset/default.nix
index 7e9151a5555d..fb7db4d3d4ba 100644
--- a/pkgs/os-specific/linux/vendor-reset/default.nix
+++ b/pkgs/os-specific/linux/vendor-reset/default.nix
@@ -17,6 +17,14 @@ stdenv.mkDerivation rec {
     hash = "sha256-Klu2uysbF5tH7SqVl815DwR7W+Vx6PyVDDLwoMZiqBI=";
   };
 
+  patches = [
+    # This is a temporary, vendored version of this upstream PR:
+    # https://github.com/gnif/vendor-reset/pull/86
+    # As soon as it is merged, we should be able to update this
+    # module and remove the patch.
+    ./fix-linux-6.12-build.patch
+  ];
+
   nativeBuildInputs = kernel.moduleBuildDependencies;
 
   hardeningDisable = [ "pic" ];
diff --git a/pkgs/os-specific/linux/vendor-reset/fix-linux-6.12-build.patch b/pkgs/os-specific/linux/vendor-reset/fix-linux-6.12-build.patch
new file mode 100644
index 000000000000..8d967bba4724
--- /dev/null
+++ b/pkgs/os-specific/linux/vendor-reset/fix-linux-6.12-build.patch
@@ -0,0 +1,56 @@
+From ab1b34848097587aca1f248958358ddb1dc90917 Mon Sep 17 00:00:00 2001
+From: mfrischknecht <manuel.frischknecht@gmail.com>
+Date: Sat, 23 Nov 2024 23:43:53 +0100
+Subject: [PATCH 1/2] Import `unaligned.h` from `linux`
+
+`asm/unaligned.h` has been moved to `linux/unaligned.h` since Linux v. 6.12.
+C.f. e.g. https://github.com/torvalds/linux/commit/5f60d5f6bbc12e782fac78110b0ee62698f3b576
+---
+ src/amd/amdgpu/atom.c | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/src/amd/amdgpu/atom.c b/src/amd/amdgpu/atom.c
+index 333961f..d14c849 100644
+--- a/src/amd/amdgpu/atom.c
++++ b/src/amd/amdgpu/atom.c
+@@ -29,7 +29,7 @@
+ #include <linux/slab.h>
+ #include <linux/delay.h>
+ #include <linux/version.h>
+-#include <asm/unaligned.h>
++#include <linux/unaligned.h>
+ 
+ //#include <drm/drm_util.h>
+ //#include <drm/drm_print.h>
+
+From 54ffd6a012e7567b0288bc5fcc3678b545bd5aec Mon Sep 17 00:00:00 2001
+From: mfrischknecht <manuel.frischknecht@gmail.com>
+Date: Wed, 27 Nov 2024 07:09:37 +0100
+Subject: [PATCH 2/2] Make new include path conditional
+MIME-Version: 1.0
+Content-Type: text/plain; charset=UTF-8
+Content-Transfer-Encoding: 8bit
+
+…so the module builds for both kernels below 6.12 and above. Thanks, @VoodaGod!
+
+Co-authored-by: Jason Rensburger <l33tjas.0n@gmail.com>
+---
+ src/amd/amdgpu/atom.c | 4 ++++
+ 1 file changed, 4 insertions(+)
+
+diff --git a/src/amd/amdgpu/atom.c b/src/amd/amdgpu/atom.c
+index d14c849..36d45ff 100644
+--- a/src/amd/amdgpu/atom.c
++++ b/src/amd/amdgpu/atom.c
+@@ -29,7 +29,11 @@
+ #include <linux/slab.h>
+ #include <linux/delay.h>
+ #include <linux/version.h>
++#if LINUX_VERSION_CODE < KERNEL_VERSION(6, 12, 0)
++#include <asm/unaligned.h>
++#else
+ #include <linux/unaligned.h>
++#endif
+ 
+ //#include <drm/drm_util.h>
+ //#include <drm/drm_print.h>

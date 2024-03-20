From: "Alexander Bakker" <ab@alexbakker.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vendor-reset: apply patch to fix build for linux 6.8
Date: Wed, 20 Mar 2024 19:57:17 +0000
Message-ID: <297520.patch.cce44ea005fb@nixpkgs.nixlore.dev>
In-Reply-To: <297520@nixpkgs.nixlore.dev>
References: <297520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297520/commits/cce44ea005fb6b02b9f53476b706da183eafaa8f
X-GitHub-Login: alexbakker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linux/vendor-reset/default.nix            |  3 ++
 .../linux/vendor-reset/linux68.patch          | 41 +++++++++++++++++++
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/os-specific/linux/vendor-reset/linux68.patch

diff --git a/pkgs/os-specific/linux/vendor-reset/default.nix b/pkgs/os-specific/linux/vendor-reset/default.nix
index f4430f3224ae..846ee94bcb15 100644
--- a/pkgs/os-specific/linux/vendor-reset/default.nix
+++ b/pkgs/os-specific/linux/vendor-reset/default.nix
@@ -18,6 +18,9 @@ stdenv.mkDerivation rec {
       url = "https://github.com/gnif/vendor-reset/commit/5bbffcd6fee5348e8808bdbfcb5b21d455b02f55.patch";
       sha256 = "sha256-L1QxVpcZAVYiaMFCBfL2EJgeMyOR8sDa1UqF1QB3bns=";
     })
+    # Fix build with Linux 6.8+
+    # https://github.com/gnif/vendor-reset/pull/77
+    ./linux68.patch
   ];
 
   nativeBuildInputs = kernel.moduleBuildDependencies;
diff --git a/pkgs/os-specific/linux/vendor-reset/linux68.patch b/pkgs/os-specific/linux/vendor-reset/linux68.patch
new file mode 100644
index 000000000000..d7821a1e5fc8
--- /dev/null
+++ b/pkgs/os-specific/linux/vendor-reset/linux68.patch
@@ -0,0 +1,41 @@
+From cc6bf3085ad43f9bbad6ef4e12a2437376d7d5c1 Mon Sep 17 00:00:00 2001
+From: Sakari <20642596+sakarie9@users.noreply.github.com>
+Date: Thu, 14 Mar 2024 10:59:15 +0800
+Subject: [PATCH] Fix build on kernel 6.8+
+
+---
+ src/amd/amdgpu/atom.c | 7 ++++++-
+ 1 file changed, 6 insertions(+), 1 deletion(-)
+
+diff --git a/src/amd/amdgpu/atom.c b/src/amd/amdgpu/atom.c
+index 9a04857..333961f 100644
+--- a/src/amd/amdgpu/atom.c
++++ b/src/amd/amdgpu/atom.c
+@@ -28,6 +28,7 @@
+ #include <linux/sched.h>
+ #include <linux/slab.h>
+ #include <linux/delay.h>
++#include <linux/version.h>
+ #include <asm/unaligned.h>
+ 
+ //#include <drm/drm_util.h>
+@@ -39,6 +40,10 @@
+ #include "atom-names.h"
+ #include "atom-bits.h"
+ 
++#if LINUX_VERSION_CODE < KERNEL_VERSION(4, 3, 0)
++#define strscpy strlcpy
++#endif
++
+ #define ATOM_COND_ABOVE 0
+ #define ATOM_COND_ABOVEOREQUAL 1
+ #define ATOM_COND_ALWAYS 2
+@@ -1424,7 +1429,7 @@ struct atom_context *amdgpu_atom_parse(struct card_info *card, void *bios)
+ 	if (*str != '\0')
+ 	{
+ 		pr_info("ATOM BIOS: %s\n", str);
+-		strlcpy(ctx->vbios_version, str, sizeof(ctx->vbios_version));
++		strscpy(ctx->vbios_version, str, sizeof(ctx->vbios_version));
+ 	}
+ 
+ 	return ctx;

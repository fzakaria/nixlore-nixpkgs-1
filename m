From: "Casey Stark" <stark@caseystark.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update directory in patch
Date: Sat, 03 Aug 2024 13:58:00 +0000
Message-ID: <331991.patch.746ab1d5af43@nixpkgs.nixlore.dev>
In-Reply-To: <331991@nixpkgs.nixlore.dev>
References: <331991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331991/commits/746ab1d5af433afefcb990299fdadc0512875d23
X-GitHub-Login: starkca90
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../0001-module-fix-build-on-linux-6.10.patch      | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/os-specific/linux/kvmfr/0001-module-fix-build-on-linux-6.10.patch b/pkgs/os-specific/linux/kvmfr/0001-module-fix-build-on-linux-6.10.patch
index 7c949f0971a8..eda06d60452a 100644
--- a/pkgs/os-specific/linux/kvmfr/0001-module-fix-build-on-linux-6.10.patch
+++ b/pkgs/os-specific/linux/kvmfr/0001-module-fix-build-on-linux-6.10.patch
@@ -11,8 +11,8 @@ Fixes #1124 - Thanks @pongo1231
 
 diff --git a/module/dkms.conf b/module/dkms.conf
 index 9d2a02c0..486a61ed 100644
---- a/module/dkms.conf
-+++ b/module/dkms.conf
+--- a/dkms.conf
++++ b/dkms.conf
 @@ -1,5 +1,5 @@
  PACKAGE_NAME="kvmfr"
 -PACKAGE_VERSION="0.0.9"
@@ -22,16 +22,16 @@ index 9d2a02c0..486a61ed 100644
  CLEAN="make KDIR=${kernel_source_dir} clean"
 diff --git a/module/kvmfr.c b/module/kvmfr.c
 index b5acd18d..c99a5d79 100644
---- a/module/kvmfr.c
-+++ b/module/kvmfr.c
+--- a/kvmfr.c
++++ b/kvmfr.c
 @@ -30,6 +30,7 @@
  #include <linux/highmem.h>
  #include <linux/memremap.h>
  #include <linux/version.h>
 +#include <linux/vmalloc.h>
- 
+
  #include <asm/io.h>
- 
--- 
+
+--
 2.45.2
 

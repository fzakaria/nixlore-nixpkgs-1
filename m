From: "Paul Nicholson" <brenix@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Clear pointer too
Date: Sun, 04 Feb 2024 17:47:40 +0000
Message-ID: <286330.patch.51383c5add92@nixpkgs.nixlore.dev>
In-Reply-To: <286330@nixpkgs.nixlore.dev>
References: <286330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286330/commits/51383c5add92824eeed6dd9c12697a4376beaed6
X-GitHub-Login: brenix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libvirt/0003-substitute-modules-path.patch         | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/libvirt/0003-substitute-modules-path.patch b/pkgs/development/libraries/libvirt/0003-substitute-modules-path.patch
index bdf9e4fab54d..90456123b5fe 100644
--- a/pkgs/development/libraries/libvirt/0003-substitute-modules-path.patch
+++ b/pkgs/development/libraries/libvirt/0003-substitute-modules-path.patch
@@ -1,15 +1,19 @@
 diff --git a/src/util/virpci.c b/src/util/virpci.c
-index 780b4f9eec..0edb848d14 100644
+index 780b4f9..a383df1 100644
 --- a/src/util/virpci.c
 +++ b/src/util/virpci.c
-@@ -1461,7 +1461,9 @@ virPCIDeviceFindBestVFIOVariant(virPCIDevice *dev,
+@@ -1460,8 +1460,12 @@ virPCIDeviceFindBestVFIOVariant(virPCIDevice *dev,
+ 
      uname(&unameInfo);
      modulesAliasPath = g_strdup_printf("/lib/modules/%s/modules.alias", unameInfo.release);
-     if (virFileReadAll(modulesAliasPath, 8 * 1024 * 1024, &modulesAliasContent) < 0)
+-    if (virFileReadAll(modulesAliasPath, 8 * 1024 * 1024, &modulesAliasContent) < 0)
 -        return -1;
++    if (virFileReadAll(modulesAliasPath, 8 * 1024 * 1024, &modulesAliasContent) < 0) {
++        g_clear_pointer(&modulesAliasPath, g_free);
 +        modulesAliasPath = g_strdup_printf("/run/booted-system/kernel-modules/lib/modules/%s/modules.alias", unameInfo.release);
 +        if (virFileReadAll(modulesAliasPath, 8 * 1024 * 1024, &modulesAliasContent) < 0)
 +            return -1;
++    }
  
      /* Look for all lines that are aliases for vfio_pci drivers.
       * (The first line is always a comment, so we can be sure "alias"

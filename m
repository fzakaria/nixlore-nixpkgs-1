From: "Paul Nicholson" <brenix@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Remove g_clear_pointer
Date: Sun, 04 Feb 2024 17:47:41 +0000
Message-ID: <286330.patch.56ff1d852101@nixpkgs.nixlore.dev>
In-Reply-To: <286330@nixpkgs.nixlore.dev>
References: <286330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286330/commits/56ff1d852101d952ae72ad02e3732a60269cd21d
X-GitHub-Login: brenix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/libvirt/0003-substitute-modules-path.patch     | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/libvirt/0003-substitute-modules-path.patch b/pkgs/development/libraries/libvirt/0003-substitute-modules-path.patch
index 90456123b5fe..58fc00ab8504 100644
--- a/pkgs/development/libraries/libvirt/0003-substitute-modules-path.patch
+++ b/pkgs/development/libraries/libvirt/0003-substitute-modules-path.patch
@@ -1,15 +1,14 @@
 diff --git a/src/util/virpci.c b/src/util/virpci.c
-index 780b4f9..a383df1 100644
+index 780b4f9..41cb855 100644
 --- a/src/util/virpci.c
 +++ b/src/util/virpci.c
-@@ -1460,8 +1460,12 @@ virPCIDeviceFindBestVFIOVariant(virPCIDevice *dev,
+@@ -1460,8 +1460,11 @@ virPCIDeviceFindBestVFIOVariant(virPCIDevice *dev,
  
      uname(&unameInfo);
      modulesAliasPath = g_strdup_printf("/lib/modules/%s/modules.alias", unameInfo.release);
 -    if (virFileReadAll(modulesAliasPath, 8 * 1024 * 1024, &modulesAliasContent) < 0)
 -        return -1;
 +    if (virFileReadAll(modulesAliasPath, 8 * 1024 * 1024, &modulesAliasContent) < 0) {
-+        g_clear_pointer(&modulesAliasPath, g_free);
 +        modulesAliasPath = g_strdup_printf("/run/booted-system/kernel-modules/lib/modules/%s/modules.alias", unameInfo.release);
 +        if (virFileReadAll(modulesAliasPath, 8 * 1024 * 1024, &modulesAliasContent) < 0)
 +            return -1;

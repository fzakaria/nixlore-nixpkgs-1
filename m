From: "Paul Nicholson" <brenix@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Add g_clear_pointer
Date: Sun, 04 Feb 2024 17:47:42 +0000
Message-ID: <286330.patch.c5b88373a22c@nixpkgs.nixlore.dev>
In-Reply-To: <286330@nixpkgs.nixlore.dev>
References: <286330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286330/commits/c5b88373a22ca5445f60f238f543d3849a78135b
X-GitHub-Login: brenix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/libvirt/0003-substitute-modules-path.patch     | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/libvirt/0003-substitute-modules-path.patch b/pkgs/development/libraries/libvirt/0003-substitute-modules-path.patch
index 58fc00ab8504..90456123b5fe 100644
--- a/pkgs/development/libraries/libvirt/0003-substitute-modules-path.patch
+++ b/pkgs/development/libraries/libvirt/0003-substitute-modules-path.patch
@@ -1,14 +1,15 @@
 diff --git a/src/util/virpci.c b/src/util/virpci.c
-index 780b4f9..41cb855 100644
+index 780b4f9..a383df1 100644
 --- a/src/util/virpci.c
 +++ b/src/util/virpci.c
-@@ -1460,8 +1460,11 @@ virPCIDeviceFindBestVFIOVariant(virPCIDevice *dev,
+@@ -1460,8 +1460,12 @@ virPCIDeviceFindBestVFIOVariant(virPCIDevice *dev,
  
      uname(&unameInfo);
      modulesAliasPath = g_strdup_printf("/lib/modules/%s/modules.alias", unameInfo.release);
 -    if (virFileReadAll(modulesAliasPath, 8 * 1024 * 1024, &modulesAliasContent) < 0)
 -        return -1;
 +    if (virFileReadAll(modulesAliasPath, 8 * 1024 * 1024, &modulesAliasContent) < 0) {
++        g_clear_pointer(&modulesAliasPath, g_free);
 +        modulesAliasPath = g_strdup_printf("/run/booted-system/kernel-modules/lib/modules/%s/modules.alias", unameInfo.release);
 +        if (virFileReadAll(modulesAliasPath, 8 * 1024 * 1024, &modulesAliasContent) < 0)
 +            return -1;

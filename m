From: "Paul Nicholson" <brenix@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] libvirt: substitute modules path
Date: Sun, 04 Feb 2024 17:47:39 +0000
Message-ID: <286330.patch.d0a17acbf6e6@nixpkgs.nixlore.dev>
In-Reply-To: <286330@nixpkgs.nixlore.dev>
References: <286330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286330/commits/d0a17acbf6e622cb8875ae5d7ac0f05d0ab46fc6
X-GitHub-Login: brenix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libvirt/0003-substitute-modules-path.patch    | 15 +++++++++++++++
 pkgs/development/libraries/libvirt/default.nix    |  2 ++
 2 files changed, 17 insertions(+)
 create mode 100644 pkgs/development/libraries/libvirt/0003-substitute-modules-path.patch

diff --git a/pkgs/development/libraries/libvirt/0003-substitute-modules-path.patch b/pkgs/development/libraries/libvirt/0003-substitute-modules-path.patch
new file mode 100644
index 000000000000..bdf9e4fab54d
--- /dev/null
+++ b/pkgs/development/libraries/libvirt/0003-substitute-modules-path.patch
@@ -0,0 +1,15 @@
+diff --git a/src/util/virpci.c b/src/util/virpci.c
+index 780b4f9eec..0edb848d14 100644
+--- a/src/util/virpci.c
++++ b/src/util/virpci.c
+@@ -1461,7 +1461,9 @@ virPCIDeviceFindBestVFIOVariant(virPCIDevice *dev,
+     uname(&unameInfo);
+     modulesAliasPath = g_strdup_printf("/lib/modules/%s/modules.alias", unameInfo.release);
+     if (virFileReadAll(modulesAliasPath, 8 * 1024 * 1024, &modulesAliasContent) < 0)
+-        return -1;
++        modulesAliasPath = g_strdup_printf("/run/booted-system/kernel-modules/lib/modules/%s/modules.alias", unameInfo.release);
++        if (virFileReadAll(modulesAliasPath, 8 * 1024 * 1024, &modulesAliasContent) < 0)
++            return -1;
+ 
+     /* Look for all lines that are aliases for vfio_pci drivers.
+      * (The first line is always a comment, so we can be sure "alias"
diff --git a/pkgs/development/libraries/libvirt/default.nix b/pkgs/development/libraries/libvirt/default.nix
index 17875c415b14..b82eeb108088 100644
--- a/pkgs/development/libraries/libvirt/default.nix
+++ b/pkgs/development/libraries/libvirt/default.nix
@@ -132,6 +132,8 @@ stdenv.mkDerivation rec {
       zfs = "${zfs}/bin/zfs";
       zpool = "${zfs}/bin/zpool";
     })
+  ] ++ lib.optionalString isLinux [
+    ./0003-substitute-modules-path.patch
   ];
 
   # remove some broken tests

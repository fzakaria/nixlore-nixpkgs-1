From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirt: substitute modules path
Date: Sun, 04 Feb 2024 15:31:24 +0000
Message-ID: <286112.rc1477344457@nixpkgs.nixlore.dev>
In-Reply-To: <286112@nixpkgs.nixlore.dev>
References: <286112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286112#discussion_r1477344457
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libvirt/default.nix b/pkgs/development/libraries/libvirt/default.nix
> @@ -161,6 +161,9 @@ stdenv.mkDerivation rec {
>      sed -i '/qemufirmwaretest/d' tests/meson.build
>      sed -i '/qemuvhostusertest/d' tests/meson.build
>      sed -i '/qemuxml2xmltest/d' tests/meson.build
> +  '' + lib.optionalString isLinux ''
> +    substituteInPlace src/util/virpci.c \
> +      --replace '/lib/modules' '/run/current-system/kernel-modules/lib/modules'

This will likely break non-NixOS Linux. May instead need to patch something like this (untested) to work for both:
```diff
diff --git a/src/util/virpci.c b/src/util/virpci.c
index 780b4f9eec..0edb848d14 100644
--- a/src/util/virpci.c
+++ b/src/util/virpci.c
@@ -1461,7 +1461,9 @@ virPCIDeviceFindBestVFIOVariant(virPCIDevice *dev,
     uname(&unameInfo);
     modulesAliasPath = g_strdup_printf("/lib/modules/%s/modules.alias", unameInfo.release);
     if (virFileReadAll(modulesAliasPath, 8 * 1024 * 1024, &modulesAliasContent) < 0)
-        return -1;
+        modulesAliasPath = g_strdup_printf("/run/current-system/kernel-modules/lib/modules/%s/modules.alias", unameInfo.release);
+        if (virFileReadAll(modulesAliasPath, 8 * 1024 * 1024, &modulesAliasContent) < 0)
+            return -1;
 
     /* Look for all lines that are aliases for vfio_pci drivers.
      * (The first line is always a comment, so we can be sure "alias"
```

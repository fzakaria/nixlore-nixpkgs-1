From: "brenix" <brenix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libvirt: substitute modules path
Date: Tue, 06 Feb 2024 16:25:43 +0000
Message-ID: <286330.rc1480165724@nixpkgs.nixlore.dev>
In-Reply-To: <286330.rc1477425896@nixpkgs.nixlore.dev>
References: <286330@nixpkgs.nixlore.dev> <286330.rc1477425896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286330#discussion_r1480165724
X-GitHub-Login: brenix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libvirt/0003-substitute-modules-path.patch b/pkgs/development/libraries/libvirt/0003-substitute-modules-path.patch
> @@ -0,0 +1,15 @@
> [...]
> +--- a/src/util/virpci.c
> ++++ b/src/util/virpci.c
> +@@ -1461,7 +1461,9 @@ virPCIDeviceFindBestVFIOVariant(virPCIDevice *dev,
> +     uname(&unameInfo);
> +     modulesAliasPath = g_strdup_printf("/lib/modules/%s/modules.alias", unameInfo.release);
> +     if (virFileReadAll(modulesAliasPath, 8 * 1024 * 1024, &modulesAliasContent) < 0)
> +-        return -1;
> ++        modulesAliasPath = g_strdup_printf("/run/booted-system/kernel-modules/lib/modules/%s/modules.alias", unameInfo.release);

Having just `g_clear_pointer(&modulesAliasPath);` does not work since it requires 2 arguments and results in a build failure. I've updated it to include `g_free` as the second argument. Does this look good now?

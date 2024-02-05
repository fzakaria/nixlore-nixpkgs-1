From: "brenix" <brenix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libvirt: substitute modules path
Date: Mon, 05 Feb 2024 04:02:52 +0000
Message-ID: <286330.rc1477643784@nixpkgs.nixlore.dev>
In-Reply-To: <286330.rc1477425896@nixpkgs.nixlore.dev>
References: <286330@nixpkgs.nixlore.dev> <286330.rc1477425896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286330#discussion_r1477643784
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

So, the modulesAliasPath is already set up with g_autofree earlier in code. So, I don't think that g_clear_pointer(&modulesAliasPath) is needed; though I'm not too familiar with C. I did adjust the logic a bit though.

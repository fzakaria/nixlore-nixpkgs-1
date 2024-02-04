From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libvirt: substitute modules path
Date: Sun, 04 Feb 2024 19:29:35 +0000
Message-ID: <286330.rc1477425896@nixpkgs.nixlore.dev>
In-Reply-To: <286330.patch.c5b88373a22c@nixpkgs.nixlore.dev>
References: <286330@nixpkgs.nixlore.dev> <286330.patch.c5b88373a22c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286330#discussion_r1477425896
X-GitHub-Login: jtojnar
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

You should `g_clear_pointer(&modulesAliasPath)`  before re-setting the variable or the original value will leak.

Alternately, use a separate variable and have that `g_autofree`. See https://developer.gnome.org/documentation/guidelines/programming/memory-management.html

From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libvirt: substitute modules path
Date: Mon, 05 Feb 2024 04:58:31 +0000
Message-ID: <286330.rc1477666953@nixpkgs.nixlore.dev>
In-Reply-To: <286330.rc1477425896@nixpkgs.nixlore.dev>
References: <286330@nixpkgs.nixlore.dev> <286330.rc1477425896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286330#discussion_r1477666953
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

`g_autofree` clears the value of the pointer at the end of the block scope where the variable is defined . If you overwrite the value of the variable before then, only the final value will be cleaned – unlike C++ smart pointers (which override `operator=`) or Rust (which calls destructor automatically on shadowing), C has no way to access the previous pointer values to free.

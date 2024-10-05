From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] msi-ec-kmods: init at 0-unstable-2024-09-19
Date: Sat, 05 Oct 2024 17:16:14 +0000
Message-ID: <343038.rc1788648406@nixpkgs.nixlore.dev>
In-Reply-To: <343038.patch.2aa9d16122a4@nixpkgs.nixlore.dev>
References: <343038@nixpkgs.nixlore.dev> <343038.patch.2aa9d16122a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343038#discussion_r1788648406
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/msi-ec/patches/Makefile b/pkgs/os-specific/linux/msi-ec/patches/Makefile
> @@ -0,0 +1,21 @@
> [...]
> +# environment using a Nix shell or build this from a specially crafted Nix
> +# derivation.
> +#
> +# This file follows the conventions written down here:
> +# https://docs.kernel.org/kbuild/modules.html
> +# Make it possible to override the kernel src tree location from Nix derivation.
> +KERNEL ?= $(shell uname -r)
> +KERNELDIR ?= /lib/modules/$(KERNEL)/build/

```suggestion
KERNELDIR ?= /lib/modules/$(KERNEL)/build/
ccflags-y := -std=gnu11 -Wno-declaration-after-statement
```

These are the [flags used by upstream](https://github.com/m1dugh/msi-ec/blob/e261feba4ae92d1626ed5a9c1ce89883b303524c/Makefile#L5). We should use them if possible.

Docs about this: https://www.kernel.org/doc/Documentation/kbuild/makefiles.txt

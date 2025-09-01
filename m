From: "digitalrane" <digitalrane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Xen multiboot kernel to bootspec and package, refactor boot options, add xen bootspec support to Limine
Date: Mon, 01 Sep 2025 20:56:55 +0000
Message-ID: <393287.rc2314563345@nixpkgs.nixlore.dev>
In-Reply-To: <393287.rc2314057964@nixpkgs.nixlore.dev>
References: <393287@nixpkgs.nixlore.dev> <393287.rc2314057964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393287#discussion_r2314563345
X-GitHub-Login: digitalrane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/limine/limine-install.py b/nixos/modules/system/boot/loader/limine/limine-install.py
> @@ -129,11 +139,136 @@ def get_kernel_uri(kernel_path: str) -> str:
> [...]
> +        # Upstream Limine issue #483
> +        entry += 'protocol: multiboot\n'
> +        entry += (
> +            'path: ' + get_copied_path_uri(bootspec.xen['multibootPath'], f'xen/{gen}') + '\n'
> +        )
> +        # set params as the multiboot executable's parameters
> +        if 'params' in bootspec.xen and len(bootspec.xen['params']) > 0:
> +            # TODO: Understand why the first argument is ignored below?

The TODO is still current yes - there's discussion in other threads on this PR about them. There were issues created with Limine which were subsequently closed when moving to Codeberg, but the issue described by this TODO should ideally be investigated further.

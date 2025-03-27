From: "digitalrane" <digitalrane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Xen multiboot kernel to bootspec and package, refactor boot options, add xen bootspec support to Limine
Date: Thu, 27 Mar 2025 22:25:34 +0000
Message-ID: <393287.rc2017673029@nixpkgs.nixlore.dev>
In-Reply-To: <393287.rc2017437924@nixpkgs.nixlore.dev>
References: <393287@nixpkgs.nixlore.dev> <393287.rc2017437924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393287#discussion_r2017673029
X-GitHub-Login: digitalrane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/limine/limine-install.py b/nixos/modules/system/boot/loader/limine/limine-install.py
> @@ -113,6 +113,15 @@ def get_kernel_uri(kernel_path: str) -> str:
> [...]
> +@dataclass
> +class XenBootSpec:
> +    """Represent the bootspec extension for Xen dom0 kernels"""
> +
> +    xenEfi: str
> +    xenMultiboot: str
> +    xenVersion: str
> +    xenParams: List[str]

Thanks, I did miss these when merging the two PRs back together. I've pushed a commit to make them consistent again, and also changed double quotes to single quotes in the changes, with the exception of the docstrings, or where double quotes have been used as part of log messages with the intent of the double quotes being present in the log messages themselves.

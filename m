From: "DanielSidhion" <DanielSidhion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] update the kernel config documentation to use `nix-shell`
Date: Fri, 03 Nov 2023 17:05:07 +0000
Message-ID: <265057.rc1381989281@nixpkgs.nixlore.dev>
In-Reply-To: <265057.rc1381717821@nixpkgs.nixlore.dev>
References: <265057@nixpkgs.nixlore.dev> <265057.rc1381717821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265057#discussion_r1381989281
X-GitHub-Login: DanielSidhion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/packages/linux.section.md b/doc/builders/packages/linux.section.md
> @@ -18,23 +18,38 @@ How to add a new (major) version of the Linux kernel to Nixpkgs:
> [...]
> -        $ make menuconfig ARCH=arch
> -        ```
> +    3. Then for each supported platform (`i686`, `x86_64`, `uml`) do the following:
> 
> -    5.  Copy `.config` over the new config file (e.g., `config-2.6.22-i686-smp`).
> +       1. Make a copy from the old config (e.g., `config-2.6.21-i686-smp`) to the new one (e.g., `config-2.6.22-i686-smp`).
> +
> +       2. Copy the config file for this platform (e.g., `config-2.6.22-i686-smp`) to `.config` in the unpacked kernel source tree.

If a previous config file exists, then a `make menuconfig` or similar would likely be helpful. However, since it looks like all of the config is not coming from any files anymore, whoever follows these steps will probably end up having to figure out all the values by themselves again, which is impractical - most of the values are already figured out in `common-config.nix`.

I'm ok with the suggestion to merge this and open another one when we have proper instructions for the current way that we build kernels, since that's likely to take a while anyway (involves contacting other people who may or may not respond quickly).

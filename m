From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] update the kernel config documentation to use `nix-shell`
Date: Fri, 03 Nov 2023 15:58:58 +0000
Message-ID: <265057.rc1381919700@nixpkgs.nixlore.dev>
In-Reply-To: <265057.rc1381717821@nixpkgs.nixlore.dev>
References: <265057@nixpkgs.nixlore.dev> <265057.rc1381717821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265057#discussion_r1381919700
X-GitHub-Login: fricklerhandwerk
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

I suspected this would be old stuff, but I'd be surprised if one wouldn't be able to make use of the output from the  convenience tool. What do you do about massive configs? Would be impractical to write out each parameter manually.

I don't care how we proceed here. Since this is a small change and the build instructions work, we could merge it and continue fixing forward with your work. In any case let's try to keep changes and the number of active open PRs small.

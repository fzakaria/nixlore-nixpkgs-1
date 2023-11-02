From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] update the kernel config documentation to use `nix-shell`
Date: Thu, 02 Nov 2023 22:01:55 +0000
Message-ID: <265057.rc1380826270@nixpkgs.nixlore.dev>
In-Reply-To: <265057@nixpkgs.nixlore.dev>
References: <265057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265057#discussion_r1380826270
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/packages/linux.section.md b/doc/builders/packages/linux.section.md
> @@ -18,23 +18,38 @@ How to add a new (major) version of the Linux kernel to Nixpkgs:
> [...]
> +
> +       3. Run `make oldconfig ARCH={i386,x86_64,um}` and answer all questions. (For the uml configuration, also add `SHELL=bash`.) Make sure to keep the configuration consistent between platforms (i.e., don’t enable some feature on `i686` and disable it on `x86_64`).
> +
> +       4. If needed, you can also run `make menuconfig`:
> +
> +          ```ShellSession
> +          $ nix-shell -p ncurses
> +          $ export NIX_CFLAGS_LINK=-lncurses

Slightly off-topic: I think `nix-shell -p ncurses -p pkg-config` allows dropping `NIX_CFLAGS_LINK`.

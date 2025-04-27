From: "pigsinablanket" <pigsinablanket@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/zswap: init module
Date: Sun, 27 Apr 2025 21:40:58 +0000
Message-ID: <401335.c2833652788@nixpkgs.nixlore.dev>
In-Reply-To: <401335@nixpkgs.nixlore.dev>
References: <401335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401335#issuecomment-2833652788
X-GitHub-Login: pigsinablanket
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Thank you for addressing #119244.
> > Considering that we already have `boot.kernel.sysctl` that provide mapping for each kernel parameters, is it worth the effort to add another module implemented in a similar manner?
> 
> I took back what I said about `boot.kernel.sysctl`. It might not work for zswap. See [#119244 (comment)](https://github.com/NixOS/nixpkgs/issues/119244#issuecomment-2833621636) for detail.

What do you think the path forward is? I see a couple options:

- Get zswap enabled by default as other linux distros have done.
- Create a zswap module wrapper around the parameters, which this PR does. This might imply that everything in `/sys/module` should have a wrapper around it. 
- Do nothing and document it on the wiki on how to configure it via `boot.kernelParams` [https://wiki.nixos.org/wiki/Swap#Zswap_swap_cache](https://wiki.nixos.org/wiki/Swap#Zswap_swap_cache).
- Somehow make a `boot.kernel.sysmodule` option to set parameters in `/sys/module`.

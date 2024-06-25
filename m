From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libvirtd NSS module not working (nscd, nsncd, libnss, libc)
Date: Tue, 25 Jun 2024 15:58:23 +0000
Message-ID: <322022.c2189340722@nixpkgs.nixlore.dev>
In-Reply-To: <322022@nixpkgs.nixlore.dev>
References: <322022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322022#issuecomment-2189340722
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I think pretty much all documentation shows the `libvirt` NSS modules early in the chain, so it seems safe enough.

We can solve this pretty easily in NixOS by using `mkBefore`. The `resolve` NSS module is put at such a priority that it will always come just after `mkBefore`'d NSS modules. I'll make a new PR when I get a chance.

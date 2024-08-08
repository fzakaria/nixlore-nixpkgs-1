From: "digitalrane" <digitalrane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/xen: refactor dom0 configuration
Date: Thu, 08 Aug 2024 02:29:11 +0000
Message-ID: <324911.c2274825871@nixpkgs.nixlore.dev>
In-Reply-To: <324911@nixpkgs.nixlore.dev>
References: <324911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324911#issuecomment-2274825871
X-GitHub-Login: digitalrane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > `objdump -h xen.efi | awk '/\.pad/ { printf("0x%016x\n", strtonum("0x"$3) + strtonum("0x"$4))};'`
> 
> That is indeed much better! We do bring in `gawk` now, but the main issue was `perl` itself.

I did try out a few different ways to do this with `sh`, however the numbers were always truncate to 15 digits which made the arithmetic return incorrect offsets. Maybe there's something hacky we can do if having `gawk` added causes issues. Please let me know if I can help with anything else, I'm very keen to help you get this merged :)

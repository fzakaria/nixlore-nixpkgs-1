From: "digitalrane" <digitalrane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/xen: refactor dom0 configuration
Date: Thu, 08 Aug 2024 01:58:59 +0000
Message-ID: <324911.c2274793680@nixpkgs.nixlore.dev>
In-Reply-To: <324911@nixpkgs.nixlore.dev>
References: <324911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324911#issuecomment-2274793680
X-GitHub-Login: digitalrane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Easy, but adding `perl` to the mix is nasty, and `xen.cfg` will need to be a temporary file in /tmp.

You can do the same calculation using `awk` if that helps to avoid bringing `perl` in:

`objdump -h xen.efi | awk '/\.pad/ { printf("0x%016x\n", strtonum("0x"$3) + strtonum("0x"$4))};'`

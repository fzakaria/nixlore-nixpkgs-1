From: "e1mo" <e1mo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] borgbackup: 1.2.8 -> 1.4.0
Date: Mon, 08 Jul 2024 18:47:28 +0000
Message-ID: <324323.c2214930328@nixpkgs.nixlore.dev>
In-Reply-To: <324323@nixpkgs.nixlore.dev>
References: <324323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324323#issuecomment-2214930328
X-GitHub-Login: e1mo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Is `BORG_EXIT_CODES=modern` helpful for the NixOS module?
> 
> [borgbackup/borg@`1.4.0`/docs/internals/frontends.rst#message-ids](https://github.com/borgbackup/borg/blob/1.4.0/docs/internals/frontends.rst?rgh-link-date=2024-07-05T11%3A39%3A19Z#message-ids) [freedesktop.org/software/systemd/man/latest/systemd.service.html](https://www.freedesktop.org/software/systemd/man/latest/systemd.service.html#SuccessExitStatus=)
> 
> SuccessExitStatus=100 (FileChangedWarning)

https://github.com/NixOS/nixpkgs/blob/9f4128e00b0ae8ec65918efeba59db998750ead6/nixos/modules/services/backup/borgbackup.nix#L36-L45

I'd rather use the `100` in `borgWrapper` and treat it as everything as expected (just like the rc 1 for generic warnings).

From: "rc-zb" <rc-zb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nerd-fonts: M+ font package containing invalid character
Date: Thu, 01 May 2025 11:47:46 +0000
Message-ID: <402922.c2844697312@nixpkgs.nixlore.dev>
In-Reply-To: <402922@nixpkgs.nixlore.dev>
References: <402922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/402922#issuecomment-2844697312
X-GitHub-Login: rc-zb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But do you suggest that naming package m+ is more reasonable than mplus?

Actually, it used to be `mplus` upstream just [a minor version earlier](https://github.com/ryanoasis/nerd-fonts/blob/v3.3.0/bin/scripts/lib/fonts.json#L701). They [changed their mind](https://github.com/ryanoasis/nerd-fonts/commit/ab68756409576b38ee9c9cb983f720f870a0c56a) in November last year:

> I am not sure why this is wrong, maybe someone renamed the Cask?
>
> Ah, here it is:
> https://github.com/Homebrew/homebrew-cask/commit/87e1c59a2b0a5b4bb18b0e174fadc857dd1cfe3d

where the Homebrew folk

> Allow + in cask names.

Nix _does allow_ `+` in attribute names, too, and the [package naming convention of Nixpkgs](https://github.com/NixOS/nixpkgs/blob/746c088e7b117ea25198a7ab13319867d7e3d8b2/pkgs/README.md#package-naming) does not block it. So I agree with @doronbehar on that we should better not override it.

From: "christoph-heiss" <christoph-heiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: floorp-unwrapped-11.14.1
Date: Wed, 10 Jul 2024 08:45:37 +0000
Message-ID: <325785.c2219920996@nixpkgs.nixlore.dev>
In-Reply-To: <325785@nixpkgs.nixlore.dev>
References: <325785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325785#issuecomment-2219920996
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It probably needs something like [8df5e0a](https://github.com/NixOS/nixpkgs/commit/8df5e0af6e390c17e680a7ae00240ad065509a88). For now, I've just added this overlay:
> 
> ```nix
> self: super: {
>   floorp-unwrapped = super.floorp-unwrapped.override ({ buildMozillaMach, ... }: { buildMozillaMach = args: (buildMozillaMach args).override { python3 = self.python311; }; });
> }
> ```

Yep, seems like the cause/fix. I'll send the update to v11.15.0 soon anyway and include this fix as necessary.

The package in the binary cache is fine though, so if you just pull it from there instead of rebuilding this massive thing you'd be just fine too.

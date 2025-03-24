From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] vim*: organize
Date: Mon, 24 Mar 2025 21:54:10 +0000
Message-ID: <392471.c2749487944@nixpkgs.nixlore.dev>
In-Reply-To: <392471@nixpkgs.nixlore.dev>
References: <392471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392471#issuecomment-2749487944
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There seems to be unnecessary renaming like the `vim2nix` folder or the `markdown-preview.nvim` (the renaming is worse imo). the moving of the hooks or vim-utils.nix.
> 
> nixpkgs is used by many people, let's not rename for the sake of renaming. It can break PRs, forks etc. I know it will break mine, the nixpkgs updater.

I can sympathies with this, but I don't think we should shy away from renaming things in cases where most contributors agree the new name/structure/layout is better.

Maybe this would be easier to judge and review if each of the reorganizations was moved to a dedicated PR?


> I also dont like the negative in `non-generated` path. Some of them can be "generated" via nix-update or not.

I agree we could come up with a better name, although I think the negativity is intended to encourage people to contribute plugins using the usual "generated" approach. The non-generated plugins _should_ be the exception, so a negative name makes some sense to me.

Not sure what you mean by some of them can be generated. Surely any that can be generated would be moved _out_ of the non-generated tree and into `generated.nix`?

> I kinda liked having all overrides in one file, I found it made it easier to contribute because you knew you just had to look in one place.

I think we still have all overrides in one file. The other files are not overriding anything, but rather adding entire packages.

IMO it was more confusing before, having the overrides file contain a mix of overrides and package definitions.

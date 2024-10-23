From: "bmillwood" <bmillwood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] factorio: give advice on how to retain source tarball
Date: Wed, 23 Oct 2024 09:50:43 +0000
Message-ID: <350475.c2431557857@nixpkgs.nixlore.dev>
In-Reply-To: <350475@nixpkgs.nixlore.dev>
References: <350475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350475#issuecomment-2431557857
X-GitHub-Login: bmillwood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I think the case for using it for factorio in particular is unusually strong, since if you can't get the credentials working it has to be download manually.
> 
> Why can't you get the credentials to work? That's more the main problem here.

To be honest after my first attempt I didn't really look into it, since the package immediately recommended another way to me, so I just did that instead. But thinking about it now, I still don't want to redownload the tar even if I do get it working automatically, because:
1. it takes time to download, it's nearly 4G,
2. I use copy-on-write snapshotting backups, so every time i delete and redownload it, I lose sharing between my backups, so I store another copy of it, wasting another 4G.

I think if we recommend the prefetch method in the error text, we should also try to make it work nicely.

> Also just running their standalone download with steam-run also works pretty well.

I mean sure, but with that attitude why package it at all? I guess your point is that we don't need to try too hard to cater to niche problems / uses, which I'll agree with, but nevertheless if there's cheap things we can do to improve the packaged version, still seems nice to do them.

> You could just do `system.extraDependencies [ factorio.src ];`

ah, thanks. I thought I had tried something like that when I first came up with this trick, but I knew less about nix back then and I guess didn't try the right things.

I've pushed a version that just gives this advice, although I think it would be improved if I also had advice for people using nix without nixos.

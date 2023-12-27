From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rocmPackages: drop symlinks & split outputs
Date: Wed, 27 Dec 2023 01:44:20 +0000
Message-ID: <276846.c1869868139@nixpkgs.nixlore.dev>
In-Reply-To: <276846@nixpkgs.nixlore.dev>
References: <276846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/276846#issuecomment-1869868139
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Hmm, we could do each separately behind an optionalString guard.
> 
> That doesn't really sound like much of a solution... but are these actually ever accessed at runtime?

After thinking about it in the shower, it would still be problematic, since even if we got it to only do say, "gfx90", the user would still have to recompile rocblas itself (which shouldn't be too bad, since it's only using one gpu target!), or use a non-nixos cache.

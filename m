From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Move `lib` to a separate repository
Date: Fri, 14 Feb 2025 02:47:23 +0000
Message-ID: <381862.c2658142906@nixpkgs.nixlore.dev>
In-Reply-To: <381862@nixpkgs.nixlore.dev>
References: <381862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/381862#issuecomment-2658142906
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [@sersorrel](https://github.com/sersorrel)
> 
> > Is there a technical reason that this is impossible? I would naively assume that a GHA workflow could automatically label PRs that touch files in `lib`.
> 
> It [does label _PRs_ already](https://github.com/NixOS/nixpkgs/blob/fc04e24292037cb62c71faed8b0eeb61ad2f536a/.github/labeler.yml#L253-L257), but it can't label (non-PR) issues automatically :)
> 
> > this makes me a tad uneasy. how do you propose to catch lib changes which result in nixpkgs breakage?
> 
> Oh that's a great point, so we should keep running the full eval in the lib repo.
> 
> [@ConnorBaker](https://github.com/ConnorBaker)
> 
> Yup, because if the repo gets mirrored to Nixpkgs' `lib` directory, there's effectively no change for how Nix evaluates it :)

How exactly will this work? Will `lib` be removed from `nixpkgs` and placed into a separate repository, or will it simply be cloned, with all `lib`-related development happening in that new repository and then mirrored back into `nixpkgs`? If that's the case, how will all the changes made in the separate repository be synced back into `nixpkgs`?

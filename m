From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetchYarnBerryDeps: init
Date: Tue, 22 Apr 2025 07:37:13 +0000
Message-ID: <399404.c2820422155@nixpkgs.nixlore.dev>
In-Reply-To: <399404@nixpkgs.nixlore.dev>
References: <399404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399404#issuecomment-2820422155
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for asking.
You can determine the offlineCache hash for a given yarn.lock using  `nix run .#yarn-berry_<berryVersion>.yarn-berry-fetcher -- prefetch <path/to/yarn.lock> [path/to/missing-hashes.json]`.
Just like any FOD fetcher, nix-universal-prefetch can also be used, or you can remove the hash, try to build and copy the "got:" hash from the nix output (which is roughly what nix-universal-prefetch does).

Flokli and I will work on the documentation topic a bit tomorrow.

22 Apr 2025 08:55:24 Florian ***@***.***>:

>
>      [Image]*gador* left a comment (NixOS/nixpkgs#399404)[https://github.com/NixOS/nixpkgs/pull/399404#issuecomment-2820251348]
>
>
> It /should/ be handled by nix-update, doesn't mean it currently is. I don't know about the specifics of pgadmin, but general support for yarnBerryFetcher in nix-update will be needed for the other packages anyways (nix-update should look at the *offlineCache.berryVersion* attribute to determine which fetcher to use to update the offlineCache hash),
>
> So in the absence of a working *nix-update* script, how should I (and other maintaners) go about updating the cache?
>
> and most of what I could see in the pgadmin update script was related to generating the lockfile.
>
> Absolutely. Don't get me wrong. I love to get rid of all that hacky fetching and substituting. So thank you for finding an alternative to #355053[https://github.com/NixOS/nixpkgs/pull/355053] ! I would just have loved some communication first ;-)
>
> —
> Reply to this email directly, view it on GitHub[https://github.com/NixOS/nixpkgs/pull/399404#issuecomment-2820251348], or unsubscribe[https://github.com/notifications/unsubscribe-auth/BOHJVHCQZP6ZKCEONSJIBNL22XRVTAVCNFSM6AAAAAB3KDFIUCVHI2DSMVQWIX3LMV43OSLTON2WKQ3PNVWWK3TUHMZDQMRQGI2TCMZUHA].
> You are receiving this because you authored the thread.
>

From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] obs-studio: 30.2.3 -> 31.0.1
Date: Mon, 13 Jan 2025 18:03:18 +0000
Message-ID: <369193.c2587817935@nixpkgs.nixlore.dev>
In-Reply-To: <369193@nixpkgs.nixlore.dev>
References: <369193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369193#issuecomment-2587817935
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since you're already touching the *libcef* related parts in this PR, could we maybe also get an overridable flag to disable the browser? Given that the entire obs-studio closure is 3.6 GiB in size and 1.8 GiB of those are *libcef* which some people probably aren't even using it would be nice to be able to optionally get rid of it (most `rm`s in the fixup phase will fail when the files don't exist which makes *overrideAttrs* more than tedious).
I was working on [a patch to make the browser support optional](https://github.com/benaryorg/nixpkgs/commit/obs-no-browser) when I stumbled upon this here which touches the vast majority of the flags anyway, so I thought I'd mention it.

I mean.… my entire desktop system has a closure size of around 11 GiB, and 10% of those are *libcef* just because of *obs-studio* which doesn't sit right with me (and my Hydra is throwing diskspace warnings at me).
If you'd prefer I can provide a patch either on top of this PR or *master*, given I already wrote the latter, either here or in a separate PR.

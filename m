From: "wrvsrx" <wrvsrx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] calibre: build it from git source instead of tarball
Date: Thu, 20 Jun 2024 01:32:54 +0000
Message-ID: <289684.c2179657229@nixpkgs.nixlore.dev>
In-Reply-To: <289684@nixpkgs.nixlore.dev>
References: <289684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289684#issuecomment-2179657229
X-GitHub-Login: wrvsrx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @wrvsrx I still do not understand why you insist to build calibre from git sources instead of using a release tarball.

1. User friendness. [Overriding](https://ryantm.github.io/nixpkgs/using/overrides/) is a common pattern in nixpkgs, this PR (and the new PR I will make) make it easier to cherry-pick other patches for users since they just need to apply the patch without changing the build phase and build inputs.
2. Safety. Think about [story of zk](https://news.ycombinator.com/item?id=40017310).
3. Reproducibility.

Some responses to your previous question:

1. 
> Dependencies on sphinx, for example.

In nix `build time dependency` is different from `runtime dependency`, we can make sphinx a build time dependency rather than a runtime dependency.  Users will only download calibre and its run time dependencies from nixpkgs' binary cache.

2. 
> You also add additional unwarranted problems for assets that you have no valid use case for modifying, and then have to apply patches to do that offline:
>   isocodes
>   translations
>   cacerts
>   user agents

Upstream has accepted my PR, so patch is no longer needed.

---

I was wondering if you could explain why you think building from tarball is better? @eli-schwartz

From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] fetchurl: remove most mirrors
Date: Wed, 21 May 2025 01:24:04 +0000
Message-ID: <409110.c2896194778@nixpkgs.nixlore.dev>
In-Reply-To: <409110@nixpkgs.nixlore.dev>
References: <409110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409110#issuecomment-2896194778
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Here's what I am (very slightly) worried about.
> 
> Before this patch, assuming that the first mirror in the list returned the FOD-hash-appropriate contents, a `nix-build --check whatever.src` would succeed.
> 
> Let's use as our example `pig` which is hosted at `mirror://apache/pig/${pname}-${version}/${pname}-${version}.tar.gz`. When I run `nix-build --check pig.src`, I'm not in fact checking whether every mirror returns this information -- just the first one.
> 
> So all I _really_ know is whether https://dlcdn.apache.org/pig/pig-0.17.0/pig-0.17.0.tar.gz works -- not whether ftp://ftp.funet.fi/pub/mirrors/apache.org/pig/pig-0.17.0/pig-0.17.0.tar.gz worked, let alone any of the others.
> 
> After this patch, I'm checking to see whether https://downloads.apache.org/pig/pig-0.17.0/pig-0.17.0.tar.gz works.

(I am talking here only about dropping mirrors, not about the other changes to mirrors in some of the commits.)

Semantically, I would not quite say that is true. You are checking the first one *if it works*. The only reason we have the backups is that it might *not* work. The mirror list only makes sense if we assume these properties:

1. The first link may not always work (because of transient conditions on either side of the connection, or because a link went 404).
2. Any links that *do* work will return the same hash.

Otherwise, if a link fails to work because of transient conditions, then you can fall back to a mirror that has the wrong hash. And therefore my response is: this problem already exists; it just might not be easy to observe.

Note that the vast majority of these FODs will already be cache. Some of them will likely have already died upstream without anyone noticing yet. So we do already have that kind of problem before this PR.

Anyway, let’s consider a few cases:

1. Previously we got a correct‐contents 200 from a non‐canonical mirror but the canonical mirrors return a 404 because the thing was removed and I either messed up leaving in archival URLs or the content was only surviving because a mirror lagged seriously behind. This is pretty bad but relying on a random mirror for preservation like this is also pretty bad anyway. I agree this case would be worth checking for but these kinds of 404s are common in Nixpkgs anyway because links die. I suspect there are few if any cases like this because it requires weird mirror stuff to happen on top of a normal 404 condition.

2. Previously we got an incorrect‐contents 200 from a non‐canonical mirror but the canonical mirrors return a correct‐contents 200. This would be bad – it means the mirror was wrong, maybe even in a security‐relevant way! – but this is an existing problem and removing the non‐canonical mirrors makes it strictly more exposed, because it’s now more likely that you will observe the hash mismatch (that was already existing, and possible to observe under certain conditions).

3. Previously we got a correct‐contents 200 from a non‐canonical mirror but the canonical mirrors return an incorrect‐contents 200. I don’t know what this would mean given the basic trust model of mirrors: if cdn.kernel.org returns a different hash to a mirror then the mirror is wrong or something is very bad. So I consider this case somewhat incoherent.

4. Previously we got a 404 from a non‐canonical mirror (that didn’t happen in the past, or we wouldn’t have a hash recorded for the FOD at all, I guess?) but now we get a 200 from a canonical mirror. Yay, this is good: we fixed the FOD.

So the only thing I really worry about here is (1), because (2) makes a pre‐existing problem strictly more exposed, (3) makes no sense to me, and (4) is good. But I also don’t think (1) is any worse than the general Nixpkgs link rot problem (that FOD caching protects somewhat against in practice), and I also think it’s less likely.

That’s why I am only worried about changing mirrors, not removing them (as long as the ones being removed are non‐canonical and canonical ones remain). We already do not know for sure which mirror will be selected (that’s the whole point of the mechanism), so every problem removing mirrors creates already exists stochastically; the only model that makes sense for maintaining lists of mirrors implies that removing them is safe except for the (1) case; the FOD cache buffers against any problem in practice; and any potential changes seem to me either desirable or both uncommon and pedestrian in nature.

> The testing I want to perform is this:
> 
> 1. For every derivation which uses any mirror modified in this PR
> 2. For every entry in the mirror list
> 3. Does that realized URL correctly download something that matches the given hash in the derivation
> 
> I'm willing to relax this and do a bunch of spot checks then merge. But I want to be able to do the full thing.

Sure, I don’t oppose doing this, but I think it’ll be somewhat of a pain. There’s 1124 files in `by-name` that use `mirror://`, so those would be pretty easy to check if you assume it’s always in `src` (not necessarily a safe assumption). But then there’s also a bunch of other stuff, the entire CPAN/CRAN set, etc.

Perhaps you could edit `fetchurl` to make some change in the `.drv` when a `mirror://` URL is used, generate a list of rebuilds, and then build only the `fetchurl` FODs. I think that would be comprehensive.

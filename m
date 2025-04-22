From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.moltenvk: fix the eval on `linux`
Date: Tue, 22 Apr 2025 21:53:33 +0000
Message-ID: <400739.c2822564283@nixpkgs.nixlore.dev>
In-Reply-To: <400739@nixpkgs.nixlore.dev>
References: <400739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400739#issuecomment-2822564283
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fair enough! I don’t object to the principle here, but I am more uncertain about how we can make it work in practice. For instance, https://github.com/NixOS/nixpkgs/pull/400427 is going to introduce more of this, because `${libGL}` is sensible to do on Linux but not on Darwin where it’s `null`. `libintl` is precedent for a package that is `null` on platforms where it’s irrelevant. We could point things at random stub package instead – but then on the wrong platforms they’ll just interpolate to nonsense results rather than throwing an error. We probably *do* want `${libGL}` to break loudly on packages that are trying to support Darwin, but we don’t want to burden every Linux package with guarding uses of it.

So I’m not sure what the best solution here is – I assume merging that PR is going to break your tooling, which I think is interesting and valuable, but it seems like when it comes to platform differences we approach a situation where we say `platforms = coolOS;` and then also have to do `if isCoolOS`, `lib.optionals propertyAlwaysTrueOnCoolOS`, and so on. It seems like a platform could conceivably hang basically arbitrary things off `stdenv` that would complicate this, so I wonder if tooling should at least try to bail out quickly for the case of an unsupported `platforms` value or something marked as `broken`.

On the other hand, if very few things in Nixpkgs cause this to begin with, then maybe we’re doing something wrong and should stop making it worse! But I wonder how much of that is just that Darwin generally has to support the kinds of things Linux packages expect by necessity, and there are relatively few Darwin‐only packages…

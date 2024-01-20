From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Implicit attribute defaults/overrides inside package definition
Date: Sat, 20 Jan 2024 11:26:40 +0000
Message-ID: <273534.c1902070522@nixpkgs.nixlore.dev>
In-Reply-To: <273534@nixpkgs.nixlore.dev>
References: <273534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273534#issuecomment-1902070522
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We really ought to have a place for abstract package information that isn't specific to a build of a package, or we'll keep incurring the performance and complexity cost of unused package evaluations / unnecessary overrides.

For instance, evaluating `gcc.__versions.something` requires that we evaluate `gcc`, as well as `something`, which has a real performance cost when applied at a scale that isn't tiny. Also `overrideAttrs` isn't particularly cheap. As for complexity, there's just less division of responsibilities, and the performance problem implies a strictness problem - e.g. `gcc` may fail to evaluate (well, more likely for other versioned packages perhaps). Also it's not possible to pass an exact version without the possibility that some code inspects its `__versions` to get something else instead. This could turn out a bit chaotic.

All that said, I'm glad to see some experimentation happen in this area.

#217243 was meant to mitigate some of this, but `mkDerivation` tech debt is bankrupt. I've put a plan in the bottom comments, but versioning should not be shoehorned into `mkDerivation`, regardless of whether we execute on such a plan or not.

nitpick: @amjoseph-nixpkgs It is my understanding that the convention around `__` is that `_` is reserved for libraries/frameworks/infra defined in expressions, where as `__` is reserved for things defined and/or handled by Nix itself. There's definitely a gray area, but your `__version` is an instance of the prior.

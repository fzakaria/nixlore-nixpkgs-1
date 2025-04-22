From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.moltenvk: fix the eval on `linux`
Date: Tue, 22 Apr 2025 21:44:47 +0000
Message-ID: <400739.c2822549692@nixpkgs.nixlore.dev>
In-Reply-To: <400739@nixpkgs.nixlore.dev>
References: <400739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400739#issuecomment-2822549692
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would say the nowadays tooling is too good at skipping errors :) Attributes disappear all the time (especially tests) due to simple mistakes that break evaluation.

I'm running https://trofi.github.io/posts/309-listing-all-nixpkgs-packages.html time to time to make sure most attributes evaluate without uncatchable exceptions (and to be able to build reverse dependency lists with a bit more confidence that they don't skip too much). The post accumulated about 100 past PRs over 1.5 years. Those show sometimes real ([my favourite](https://github.com/NixOS/nixpkgs/issues/277285)) sometimes benign (this case) errors.

In `nixpkgs` a derivation can hide anywhere (and most attributes can also be used directly by users). Almost all of `nixpkgs` evaluates without problems down to 4 levels of attributes nesting (with [a few exceptions](https://github.com/trofi/nixpkgs-overlays/blob/main/lib/ignorable-attrs.nix)).

If this kind of fixes is too much to bear I can skip `darwin.*` namespace and keep the hacks locally. Though it's a bit hard when it gets referenced directly from the outside. Or I can abandon the whole endeavour if the result does not look useful. I have no intention wasting peoples' time.

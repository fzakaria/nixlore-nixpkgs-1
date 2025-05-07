From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fixing `.override` interface stability
Date: Wed, 07 May 2025 21:36:48 +0000
Message-ID: <404946.c2860450396@nixpkgs.nixlore.dev>
In-Reply-To: <404946@nixpkgs.nixlore.dev>
References: <404946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404946#issuecomment-2860450396
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it would be cool if Option 3 can also generate multiple different "variants" of the same package, which is a pattern that I see often in cases where there's a lot of overlap between packages that nevertheless should remain separate out of convenience: e.g. `attic-server` (which is literally just an override of `attic-client`), or Qt themes like #367614 and #318772 that can be compiled against Qt 5 *or* 6 depending on which version of `qtPackages` they're using.

For #367614 and #318772 in particular, I currently had to add an additional entry under `by-name` and all it does is to override `qtPackages` with `libsForQt5`. That was a common point of contention from reviewers due to how "unnatural" it felt, but experimenting with multiple other approaches, it was essentially the cleanest method that I've found. Having an `override.nix` *inside* the original package would not only help with code locality, but it would open up room for maintainers to add more variants down the road. I could also see it being useful for package wrappers, to name some more examples.

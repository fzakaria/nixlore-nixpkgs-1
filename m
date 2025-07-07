From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lib/types.nix: implement getSubOptions for either
Date: Mon, 07 Jul 2025 09:23:57 +0000
Message-ID: <422272.c3044150816@nixpkgs.nixlore.dev>
In-Reply-To: <422272@nixpkgs.nixlore.dev>
References: <422272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422272#issuecomment-3044150816
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested out the "make `either` fully recursive" option and while it does add more options, they're entirely within `services.tor`, such as `services.tor.settings.ControlPort.*.GroupWritable`, and they're all ultimately of type `oneOf [ ... (listOf (oneOf [ ... submodule ]))]`. The downside is I had to update 12 recursive types in `formats` plus another 14 modules that declared their own custom recursive types. That's a lot more recursive types than I expected to find.

Alternatively this also suggests we could just update the 2 affected types in `services.tor` (by overriding `getSubOptions`/`getSubModules`/`substSubModules` to defer directly to the submodule) to get the same effect without making `either` fully recursive. There may be options in home-manager or nix-darwin that would also benefit from the fully-recursive either, but the fact that in all of nixpkgs it's just 2 of the types in `services.tor` that are affected suggests that a construct like `either (listOf submodule) …` (where the submodule isn't also at the top level of the either) is sufficiently rare that it may not show up anywhere else at all.

Edit: actually, the fully recursive change hurts some of the `tor` documentation because it modifies `services.tor.settings.DNSPort` sub-options so that e.g. `services.tor.settings.DNSPort.IsolateClientAddr` is now `services.tor.settings.DNSPort.*.IsolateClientAddr`, which happens because the `either submodule (listOf submodule)` now overrides the left's options with the right. So if we do want fully recursive we need to be smarter about merging options from both sides, though also this suggests that my `getSubOptions` impl might want to do `t2.getSubOptions prefix // t1.getSubOptions prefix` just to prioritize options from the left side.

Also we can't just trivially update those two types in `services.tor` as an alternative, because of how `substSubModules` works it's a lot more complicated to modify those types to defer to the submodule.

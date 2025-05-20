From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Allow customizing fetchurl hashedMirrors
Date: Tue, 20 May 2025 16:07:03 +0000
Message-ID: <409010.c2895051455@nixpkgs.nixlore.dev>
In-Reply-To: <409010@nixpkgs.nixlore.dev>
References: <409010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409010#issuecomment-2895051455
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’ve put up https://github.com/NixOS/nixpkgs/pull/409110.

> Although dropping problematic mirrors would help some cases, allowing customizations to the set of mirrors remains a primary concern for us: We're working in a company scenario where access to external urls is deliberately blocked by firewalls, and package sources must be fetched through company-internal mirrors.
> 
> The customizations we want to apply to the mirror list include e.g. replacing `hashedMirrors = ["https://tarballs.nixos.org"]` with `hashedMirrors = [COMPANY_INTERNAL_MIRROR]`. In short, changes that would not be appropriate to merge into nixpkgs.

Right. But the vast majority of packages don’t use the `mirror://` mechanism at all; we’re increasingly preferring to fetch sources from GitHub and other source repositories over release tarballs, for instance. So you need a solution that works for packages that don’t use `mirror://` anyway.

`hashedMirrors` is a different kind of thing IMO; a customization point for that would make sense to me. For the rest, I’m not sure I see the value: you can’t avoid downloading external URLs even if you override all of these mirrors. I think the best solution there is to set up a selective caching HTTPS proxy, which is something Nix/Nixpkgs should support quite well at this point.

The remaining value I see in `mirror://` is in templating mirrors that are used across the tree and that either might change or need fallbacks for things that get moved to an archive, yeah. But I don’t think there’s all too much of that; it’s hard to imagine ftp.gnu.org will ever move, and if it did we could just do a tree‐wide find and replace. The intersection of “fairly widely used throughout the tree” and “might require a fallback archive URL” is pretty much Linux distros, and even for Debian that’s only some ~40 uses throughout the tree, and they’d probably be happier with a `fetchurl` wrapper handling it anyway given the fairly baroque URL format. So honestly I don’t think there’s much reason to keep it around.

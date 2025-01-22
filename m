From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stevenblack-blocklist: add ipv6 support
Date: Wed, 22 Jan 2025 00:52:09 +0000
Message-ID: <374656.c2606046421@nixpkgs.nixlore.dev>
In-Reply-To: <374656@nixpkgs.nixlore.dev>
References: <374656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374656#issuecomment-2606046421
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thought I'd already mentioned that adding `networking.stevenblack.enableIPv6` would be good, hence why I was commenting on it as if it had already been added. Nonetheless, I also agree that it'd be a good idea to add. Whether it should be enabled by default or not is definitely subject to more opinions. Considering `networking.enableIPv6` already defaults to `true`, we'd already be loading the IPv6 patched files for almost all NixOS users who use this module as the PR stands, so if you're against the idea of globally assuming IPv6 to be true, then I suggest adding the additional module option as above and keeping it as `false` by default.

> I also really dislike the `.override` pattern; I believe it should be reserved only for overriding dependencies, behavioral changes (like the builtin `mkDerivation` ones!) belong in `.overrideAttrs`

Fair enough, I only say that because that's how I tend to see feature-flag behaviour in Nix derivations. There are numerous examples of this way which is why I preferred going about it that way as well.

> as I know from experience that this tends to create hidden build failures and other nasty non-easily reproducible stuff.

Fair point, most people don't report their configs when reporting build failures, which does make things harder to reproduce.

I suppose with all that being said the second package can stay, it seems to be the cleaner way to go about things at this point. My only concern is the fact that now we expose a `.package` option that is a) mutated internally based on `networking.enableIPv6`, which then b) conflicts with re-defining the `.package` value. This also results in the same concern over reproducibility, given that in _some_ cases the package used is modified according to IPv6 and not in others. To me, this means that we should either forgo allowing `.package` to be mutated, or we should use the module system to assign the package if `enableIPv6` is true, which would then force an evaluation warning for conflicting priorities, forcing the user to choose one or the other.

Either way, we would need a minor addition to the release notes regarding this module. I don't see a way to keep the NixOS module exactly as-is, whilst also adding IPv6 support for it (unless we simply force users to use `.package = pkgs.stevenblack-blocklist-ipv6` rather than `.enableIPv6` in the module system).

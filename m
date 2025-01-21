From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stevenblack-blocklist: add ipv6 support
Date: Tue, 21 Jan 2025 02:12:08 +0000
Message-ID: <374656.c2603484795@nixpkgs.nixlore.dev>
In-Reply-To: <374656@nixpkgs.nixlore.dev>
References: <374656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374656#issuecomment-2603484795
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Good use of the config.networking.enableIPv6, I was actually debating on whether it'd be a good idea to use or not, especially since Nixpkgs defaults with it on but quite a lot of people still do not have IPv6 capable hardware available.

Most people _do_ have IPv6-capable hardware, and it's been that way for a while. It's their ISP that's holding them back, and even then they could host their own NAT64.

> Currently I'm debating on the creation of a new package stevenblack-blocklist-ipv6, and the extra outputs. Both technically fit within the spirit of what I had initially done when refactoring this module, but I'm beginning to wonder if it makes it look cluttered and messy.
> 
> To clarify on the above, I don't intend to say these are necessarily bad, after all I do actually like that we leverage Hydra and the cache to store more and thereby download less on our individual machines, but I do wonder if it fits well with what other Nixpkgs maintainers/commiters would consider as good quality code. I'm hoping another reviewer can chime in on some of these things so that there's more assurance.

This is actually a semi-common pattern; it's just that usually these modifications are defined in `all-packages.nix` rather than `by-name`.

> The PR is trying to do too much now with the lib/options.nix and lib/tests/modules/declare-mkPackageOption.nix changes. These are functions used heavily in a lot of NixOS modules, and I don't think we should make a change to them in this random PR.

I feel the same way, but I don't see an easy way around this without breaking existing configs. I'll make a kludge but it won't be pretty. I'll also cherry-pick it into its own PR.

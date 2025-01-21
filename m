From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stevenblack-blocklist: add ipv6 support
Date: Tue, 21 Jan 2025 01:57:12 +0000
Message-ID: <374656.r2563322709@nixpkgs.nixlore.dev>
In-Reply-To: <374656@nixpkgs.nixlore.dev>
References: <374656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374656#pullrequestreview-2563322709
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

1. I think we should move `dontAddIPv6` into the function arguments instead of as an attribute. That way, we can use `.override` instead of `.overrideAttrs`, since this is usually the common pattern I see in Nixpkgs.
2. The PR is trying to do too much now with the `lib/options.nix` and `lib/tests/modules/declare-mkPackageOption.nix` changes. These are functions used heavily in a lot of NixOS modules, and I don't think we should make a change to them in this random PR.
3. Good use of the `config.networking.enableIPv6`, I was actually debating on whether it'd be a good idea to use or not, especially since Nixpkgs defaults with it on but quite a lot of people still do not have IPv6 capable hardware available.

Currently I'm debating on the creation of a new package `stevenblack-blocklist-ipv6`, and the extra outputs. Both technically fit within the spirit of what I had initially done when refactoring this module, but I'm beginning to wonder if it makes it look cluttered and messy.

To clarify on the above, I don't intend to say these are necessarily bad, after all I do actually like that we leverage Hydra and the cache to store more and thereby download less on our individual machines, but I do wonder if it fits well with what other Nixpkgs maintainers/commiters would consider as good quality code. I'm hoping another reviewer can chime in on some of these things so that there's more assurance.

From my end though, once you address the numbered points above, I do feel like it's fine, though I will admit it still nags me a bit. Still, a small feeling isn't enough to justify stopping a good PR.

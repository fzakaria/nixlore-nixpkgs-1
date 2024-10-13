From: "sodiboo" <sodiboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/niri: init module
Date: Sun, 13 Oct 2024 17:21:29 +0000
Message-ID: <348193.c2409057663@nixpkgs.nixlore.dev>
In-Reply-To: <348193@nixpkgs.nixlore.dev>
References: <348193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348193#issuecomment-2409057663
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>- Options for config.kdl should be made after https://github.com/NixOS/nixpkgs/pull/295211

We can have a `config` option right now as a string, i think. Afterwards, we just need to make it a `types.either (types.kdl-document types.str)`. It's a trivial backwards-compatible change, and [i did that in my `niri-flake`](https://github.com/sodiboo/niri-flake/blob/0a50b261ac5b6cdcc8eb7921a4f022c92b29d1ab/settings.nix#L1839-L1840). Just within the scope of NixOS, i don't see a reason to block on the kdl PR.

The only concern with this is potentially allowing `niri-flake` to override that type, because it's gonna want to change the type. Adding this config option to nixos isn't inherently problematic yet, as niri-flake doesn't define it at the system-level currently. But it ought to, i just haven't gotten around to that. Because `niri-flake` doesn't define it currently, if we have it defined in nixos with a `type = types.str`, and there isn't a way to override its type (which would be useful in this case, but i don't see why it would be a thing), at the very least niri-flake could just define a separate `kdlConfig` option, which would later cause a warning as having been renamed to `config`. If we want to make sure the type is overridable, the ugliest way that ought to work is having the type of `programs.niri.config` be yet another option intended for use by `niri-flake`. I don't think that would be at all suitable for nixpkgs, but it would *probably work*. Is there a better way in the nixpkgs module loader to overwrite the option *type* declared somewhere else?

"at the very least niri-flake could just define a separate `kdlConfig` option" only applies here because niri-flake is lagging behind on implementing the system-level config; and if anyone wants to implement a module in the home-manager repo, this choice of having niri-flake make a separate `kdlConfig` option is *not* viable there, because niri-flake already defines the `config` option for its home module (this paragraph is not relevant to this pull request directly, but hopefully to anyone referencing this pull request in the future)

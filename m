From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs/top-level: make package sets composable (reapply)
Date: Wed, 05 Feb 2025 20:35:34 +0000
Message-ID: <376988.c2637968609@nixpkgs.nixlore.dev>
In-Reply-To: <376988@nixpkgs.nixlore.dev>
References: <376988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376988#issuecomment-2637968609
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> I don’t know about NixVim, [but] In the case of the Nixpkgs module, we could probably import it directly from NixOS

For nixvim, the main reasons we copy-paste the module is to have custom documentation (descriptions, defaults, examples), and to avoid needing a `specialArgs.nixosModulesPath` to import from.


> My feeling is that it might be nice if we can arrange it so that `nixpkgs.pkgs` always reflects the actually instantiated package set. e.g., it could be set to `config._module.specialArgs.pkgs or config._module.args.pkgs` whenever that wouldn’t be circular?

I had the same thought earlier.

It could be non-circular with some hacks:

- Add an `apply` to the `nixpkgs.pkgs` option that ignores its parameter and instead returns the final `pkgs` argument that's actually in use.
- Manually merge `options.nixpkgs.pkgs`'s definitions for internal usage (or add `rawValue` as-per an earlier impl)

> I'm currently thinking about whether we could add those input platform args **to the elaborated system itself**.

Makes sense to me.

> I was dead set on adjusting nixos/nixpkgs to stop [passing elaborated systems]. But could the above allow the opposite i.e. make pkgs/top-level work with elaborated input, because the "original input" is preserved *inside of that*?

Interesting 👀

I like this, conceptually.

> One thing that would need to be changed first... all of `stdenv.hostPlatform == stdenv.buildPlatform` wouldn't work anymore. Those would need to be compared with `lib.systems.equals`.

From my perspective losing referential equality may be worth it. We could retain it, but at the cost of losing the input values for `buildPlatform`.

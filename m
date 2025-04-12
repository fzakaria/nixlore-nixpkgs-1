From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib: Discourage use of extend
Date: Sat, 12 Apr 2025 11:18:11 +0000
Message-ID: <376033.c2798791412@nixpkgs.nixlore.dev>
In-Reply-To: <376033@nixpkgs.nixlore.dev>
References: <376033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376033#issuecomment-2798791412
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`lib` should have been defined as
```nix
lib = {
  lib = import ./lib;
  nixos = ...;
  nixosSystem = ...;
};
```

Has that ship sailed? Possibly.

Alternatively, we could make `nixpkgsFlake.lib.extend` "drop" the non-Nixpkgs-library bits by using `//` instead of `extend`.
That will still upset some users, but far fewer.

```nix
lib = lib // {
  nixos = ...;
  nixosSystem = ...;
};
```

Maybe add a deprecation warning:
```nix
lib = lib.extend (this: old: { nixos = ...; nixosSystem = ...; }) // {
  nixos = ...;
  nixosSystem = ...;
};
```

Doing the `lib.lib` thing properly would look like this, and I would guess that over half of all flakes need to be updated for this.
`inherit (nixpkgs) lib;` -> `inherit (nixpkgs.lib) lib;`

```nix
lib =
  let
    nixpkgsLib = import ./lib;
    warnOnce =
      lib.warnIf
        ( # auto-enables after 24.11 EOL
          lib.oldestSupportedReleaseIsAtLeast 2505)
        # Needs better writing, maybe on nix.dev.
        "The Nixpkgs library is moving into `nixpkgs.lib.lib`. `nixpkgs.lib` is a standard flake output to expose functions and libraries. Nixpkgs exposes its standard library, as well as NixOS functions, such as the `nixos` library and `nixosSystem` function. These remain in `nixpkgs.lib`." null;
  in
    mapAttrs (k: v: builtins.seq warnOnce v) nixpkgsLib // {
      lib = nixpkgsLib;
      nixos = ...;
      nixosSystem = ...;
    }
```

What do you think?

Before doing any of this, we should have guides for handling dependencies on nix.dev. Things like how do you write a module file that uses bog standard lexical scope stuff instead of fancy tricks like `lib.extend` or `specialArgs`.
(hint: `importApply` or make an anonymous module in `flake.nix` inject the right option definitions, like `{ pkgs, ... }: { import = [ ./module.nix ]; services.foo.package = self.packages.${pkgs.stdenv.hostPlatform.system}.foo; }`)

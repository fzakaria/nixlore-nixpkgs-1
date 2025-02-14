From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Move `lib` to a separate repository
Date: Fri, 14 Feb 2025 10:48:41 +0000
Message-ID: <381862.c2658964636@nixpkgs.nixlore.dev>
In-Reply-To: <381862@nixpkgs.nixlore.dev>
References: <381862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/381862#issuecomment-2658964636
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Rebuilds

`nixpkgs/lib` changes basically never cause rebuilds, with the possible exclusion of `lib.systems`, which is its own thing anyway that probably shouldn't even be in a non-Nixpkgs standard library.

If we want to make it a proper component, we should move `lib.systems` to `pkgs.systems` or similar, and not manage it as part of the separate `lib` repo.

### NIxpkgs flake `lib` layout

This touches on the mistake of exposing `lib` as `nixpkgs-the-flake.lib` leaving *no real room* for flake-level library functions such as `nixosSystem` or the `nixos` entrypoint function library. Tangling those things into a single ball is confusing to users, and causes issues when the extend this antipattern, or should I say `extend`.

So concretely the flake should look like, pseudocode (not arguing for a `lib` flake input just yet):
```nix
  outputs = { lib, ... }:
  {
    lib = {
      nixpkgs.systems = import ./pkgs-lib/systems.nix { inherit inputs.lib.lib; };
      nixos = import ./nixos/lib/default.nix {
        inherit inputs.lib.lib;
        # lib.nixpkgs should also provide the Nixpkgs entrypoint
        # The import <nixpkgs> interface is messy due to the legacy `system` and `*System` params.
        nixpkgs-lib = self.lib.nixpkgs;
      }
      lib = inputs.lib.lib;
    };
    # ...
  }
```
### Rename

Part of the confusion is also that `lib` is a generic term.
The new `lib` with its reduced scope could get a different name. `liblogic`? It's about values and functions, so more like "math" and not about really domain-specific things. Could bikeshed in a new thread. Realistically though, `lib` -> `liblogic` would have to be done basically everywhere and I'm not up for it.

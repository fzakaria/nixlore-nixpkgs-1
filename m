From: "KoviRobi" <KoviRobi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix-ld: Support 32-bit portability
Date: Sat, 08 Mar 2025 19:55:52 +0000
Message-ID: <326948.c2708467241@nixpkgs.nixlore.dev>
In-Reply-To: <326948@nixpkgs.nixlore.dev>
References: <326948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326948#issuecomment-2708467241
X-GitHub-Login: KoviRobi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok I have taken a bigger break than I intended to, but coming back to this, I figured out the issue, it was because I was doing

```nix
{ pkgs, lib, config, ... }:
let
  inherit (lib) mapAttrsToList mergeAttrsList;
  cfg = config.programs.nix-ld.systems;
in
{
  config =
    mergeAttrsList
      (mapAttrsToList
        (system: cfg: {
          environment.variables = ...;
          # ...
        })
        cfg);
}
```

which creates a dynamic lazy top-level set. If I pushed the dynamic-ness inside, so that it can never produce a value for `config.programs.nix-ld`, then it removes the infinite recursion, i.e.

```nix
{ pkgs, lib, config, ... }:
let
  inherit (lib) mapAttrsToList mergeAttrsList;
  cfg = config.programs.nix-ld.systems;
in
{
  config = {
    environment.variables = mergeAttrsList (mapAttrsToList ...);
  };
}
```

TODO: Should I fix existing tests to not emit a warning due to `mkRenamedOptionModule`? It's been useful to not do so currently to check backwards compatibility.

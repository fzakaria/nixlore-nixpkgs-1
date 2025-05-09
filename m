From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/healthchecks: migration fails due to pydantic schema
Date: Fri, 09 May 2025 12:46:12 +0000
Message-ID: <401010.c2866411331@nixpkgs.nixlore.dev>
In-Reply-To: <401010@nixpkgs.nixlore.dev>
References: <401010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/401010#issuecomment-2866411331
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks so much for your attention.

Apologies, I would have made the PR myself but I wanted to test and make sure it fixed the issue, and I ran into some trouble getting my override to work.

It looks like you saw [this discussion](https://github.com/NixOS/nixpkgs/pull/404227) -- I'm curious as to your thoughts! It would be nice to make the package a little easier to override, but there may drawbacks of which I'm unaware.

In the meantime, (and for the sake of future readers looking to solve my override question above,) I was able to get an overlay working like so, many thanks to @shamrocklee for the gnarly `preservePython3PackageOverrides`:

```nix
(_: prev: {
    healthchecks =
      let
        inherit (prev) lib;
        # https://discourse.nixos.org/t/python-possible-to-override-packageoverrides/63855/3
        preservePython3PackageOverrides =
          p:
          p
          // {
            override = lib.mirrorFunctionArgs p.override (
              fdrv:
              preservePython3PackageOverrides (
                p.override (
                  previous:
                  let
                    fdrv' = lib.toFunction fdrv previous;
                  in
                  fdrv'
                  // lib.optionalAttrs (fdrv' ? python3) {
                    python3 = fdrv'.python3 // {
                      override = lib.mirrorFunctionArgs fdrv'.python3.override (
                        fdrv:
                        fdrv'.python3.override (
                          previous:
                          let
                            fdrv' = lib.toFunction fdrv previous;
                          in
                          fdrv'
                          // {
                            packageOverrides =
                              lib.composeExtensions previous.packageOverrides or (_: _: { })
                                fdrv'.packageOverrides or (_: _: { });
                          }
                        )
                      );
                    };
                  }
                )
              )
            );
          };
        python =
          let
            packageOverrides = pyfinal: pyprev: {
              pydantic = pyprev.pydantic.overridePythonAttrs rec {
                version = "2.11.4";
                src = prev.fetchFromGitHub {
                  owner = "pydantic";
                  repo = "pydantic";
                  tag = "v${version}";
                  hash = "sha256-/LMemrO01KnhDrqKbH1qBVyO/uAiqTh5+FHnrxE8BUo=";
                };
              };
              pydantic-core = pyprev.pydantic-core.overridePythonAttrs (old: rec {
                version = "2.33.2";
                src = prev.fetchFromGitHub {
                  owner = "pydantic";
                  repo = "pydantic-core";
                  tag = "v${version}";
                  hash = "sha256-2jUkd/Y92Iuq/A31cevqjZK4bCOp+AEC/MAnHSt2HLY=";
                };
                cargoDeps = prev.rustPlatform.fetchCargoVendor {
                  inherit src;
                  name = "pydantic-core-2.33.2";
                  hash = "sha256-MY6Gxoz5Q7nCptR+zvdABh2agfbpqOtfTtor4pmkb9c=";
                };
              });
            };
          in
          prev.python3.override {
            self = python;
            inherit packageOverrides;
          };
      in
      (preservePython3PackageOverrides prev.healthchecks).override {
        python3 = python;
      };
      })
```

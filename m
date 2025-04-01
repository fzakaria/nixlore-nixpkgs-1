From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixfmt-tree: refactor impl to use `treefmt.withConfig`
Date: Tue, 01 Apr 2025 12:08:35 +0000
Message-ID: <391319.c2769147282@nixpkgs.nixlore.dev>
In-Reply-To: <391319@nixpkgs.nixlore.dev>
References: <391319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391319#issuecomment-2769147282
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Based on @jfly's [feedback](https://github.com/NixOS/nixpkgs/pull/391319#discussion_r2019248186), I've reworked the `runtimePackages` -> `runtimeInputs` migrations a little:

I introduced a `nixfmtPackage` argument. This allows users to modify or replace the nixfmt package without having to explicitly override `nixfmt-rfc-style`. I'm open to alternative names or approaches here.

The (old) `runtimePackages` argument defaults to `[ nixfmtPackage ]` and the (new) `runtimeInputs` argument defaults to `[ ]`.

The _final_ `runtimeInputs` supplied to `treefmt.withConfig` is `runtimePackages ++ runtimeInputs`. Once `runtimePackages` is removed, that'll just be `[ nixfmtPackage ] ++ runtimeInputs`.

If a user _explicitly_ overrides `runtimePackages`, they will see a deprecation warning:

```
nix-repl> pkgs.nixfmt-tree.override { runtimePackages = []; }
evaluation warning: nixfmt-tree: overriding `runtimePackages` is deprecated, use `runtimeInputs` instead.
                    Note: you do not need to supply a nixfmt package when using `runtimeInputs`, however you can override `nixfmtPackage` to a different nixfmt package.
                    For additional flexibility, or to configure treefmt without nixfmt, consider using `treefmt.withConfig` instead of `nixfmt-tree`.
«derivation /nix/store/l4xmpvzzwrmhxn3bmmicw0wpa2rh4ngh-nixfmt-tree.drv»
```

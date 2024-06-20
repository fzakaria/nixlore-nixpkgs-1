From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_radicle-node:_1.0.0-rc.10_=E2=86=92_1.0.0-rc.11?=
Date: Thu, 20 Jun 2024 18:33:47 +0000
Message-ID: <321299.c2181299626@nixpkgs.nixlore.dev>
In-Reply-To: <321299@nixpkgs.nixlore.dev>
References: <321299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321299#issuecomment-2181299626
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 321299` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

1 package built:

- radicle-node

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

radicle-node:

got build log for '/nix/store/fl2n157yd6xrynj8jqymnnaaap40cw12-radicle-node-1.0.0-rc.11' from 'daemon'
When evaluating attribute ‘radicle-node’:
warning: environment-variables-go-to-env
Environment variable `PKG_CONFIG_ALLOW_CROSS` should be moved to `env` attribute rather than being passed directly to ‘stdenv.mkDerivation’.

Near pkgs/build-support/rust/build-rust-package/default.nix:135:3:
```
    |
135 |   PKG_CONFIG_ALLOW_CROSS =
    |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/environment-variables-go-to-env.md

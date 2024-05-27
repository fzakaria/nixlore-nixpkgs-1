From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_radicle-node:_1.0.0-rc.9_=E2=86=92_1.0.0-rc.10,?= =?utf-8?q?_wrappers_and_a_better_package_test?=
Date: Mon, 27 May 2024 13:05:05 +0000
Message-ID: <313740.c2133444794@nixpkgs.nixlore.dev>
In-Reply-To: <313740@nixpkgs.nixlore.dev>
References: <313740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313740#issuecomment-2133444794
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 313740` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

1 package built:

- radicle-node

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

radicle-node:

got build log for '/nix/store/2nybm8ad5kizljh3929dab57jw0c09ic-radicle-node-1.0.0-rc.9' from 'daemon'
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

From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radicle-httpd: 0.14.0 -> 0.15.0
Date: Tue, 30 Jul 2024 07:34:39 +0000
Message-ID: <330357.c2257673497@nixpkgs.nixlore.dev>
In-Reply-To: <330357@nixpkgs.nixlore.dev>
References: <330357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330357#issuecomment-2257673497
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 330357` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

2 packages built:

- nixpkgs-manual
- radicle-httpd

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

nixpkgs-manual:

Package is missing a meta section.
If the package is using runCommand please make sure to inherit or create a meta section.

radicle-httpd:

got build log for '/nix/store/6hw7zz1phk3z8xrx9vji4rjyz5d1cna6-radicle-httpd-0.15.0' from 'daemon'
When evaluating attribute ‘radicle-httpd’:
warning: environment-variables-go-to-env
Environment variable `PKG_CONFIG_ALLOW_CROSS` should be moved to `env` attribute rather than being passed directly to ‘stdenv.mkDerivation’.

Near pkgs/build-support/rust/build-rust-package/default.nix:135:3:
```
    |
135 |   PKG_CONFIG_ALLOW_CROSS =
    |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/environment-variables-go-to-env.md

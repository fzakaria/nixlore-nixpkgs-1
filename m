From: "trueNAHO" <trueNAHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] antora-lunr-extension: init at 1.0.0-alpha.8
Date: Thu, 31 Oct 2024 08:09:05 +0000
Message-ID: <332341.c2449275951@nixpkgs.nixlore.dev>
In-Reply-To: <332341@nixpkgs.nixlore.dev>
References: <332341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332341#issuecomment-2449275951
X-GitHub-Login: trueNAHO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Changelog

## v8: https://github.com/NixOS/nixpkgs/commit/4ce54003350ccc95f6ca2a0c3d4bede4a0db1f8b

- restrict permissions of the installed UI bundle file by replacing `install --mode 755` with `cp`

## v7: https://github.com/NixOS/nixpkgs/commit/a883a99c5ac0d3991c7fb955a901cd0bde5b5ba6

- install `$src/ui-bundle.zip` to `$out/ui-bundle.zip` instead of `$out` to prevent [the ZIP from being misidentified as a binary](https://github.com/NixOS/nixpkgs/blob/8885a1e21ad43f8031c738a08029cd1d4dcbc2f7/pkgs/stdenv/generic/setup.sh#L792-L795)
- properly format the "antora: add naho as maintainer" commit

## v6: https://github.com/NixOS/nixpkgs/commit/7a31aa56e8dfdaa623bc897e33cd1570b64da77c

- remove redundant `pkgs/build-support/fetchgit/deterministic-git` call

## v5: https://github.com/NixOS/nixpkgs/commit/57d984cae09a4109a98740249e30cbcd519adb3c

- format code with `nixfmt`

## v4: https://github.com/NixOS/nixpkgs/commit/a8b38f52249f80ed7724342c55f2e9f79ad1c55a

- `antora`
    - improve Git reproducibility of test framework
    - add `meta` attribute to test framework
    - sort `meta` entries

- `antora-ui-default`
    - inline `pname` value

- specify `meta.platforms` for all packages
- sort attribute declarations according to Nixpkgs conventions
- rebase on top of commit 8885a1e21ad4 ("lib/systems/architectures: add sapphirerapids/emeraldrapids")

## v3: https://github.com/NixOS/nixpkgs/commit/b63ef6df743c3164c259524875c896273d0008d5

* `antora-lunr-extension`
    * do not access files outside package

## v2: https://github.com/NixOS/nixpkgs/commit/465f7f2a4c5336268ac3e1ff3912d1ded43f39b7

* `antora`
    * verify core functionality with a minimal working example
    * move package into `pkgs/by-name` directory
    * declare `passthru.updateScript`
    * add naho as maintainer
    * minor code style improvements

* `antora-ui-default`
    * extract inline `antora-lunr-extension` package into its own package
    * fetch UI bundle from a fork to make the package reproducible

* `antora-lunr-extension`
    * verify core functionality with a minimal working example
    * disable NPM tests that are fetching data at runtime
    * add `longDescription`
    * declare `passthru.updateScript`

* add `Link: https://github.com/NixOS/nixpkgs/pull/332341` tag to every commit

## v1: https://github.com/NixOS/nixpkgs/commit/827c50d0f793a06c85460c784002054aec07f0be

* Remove unnecessary `callPackage` in `pkgs/top-level/all-packages.nix`

## v0: https://github.com/NixOS/nixpkgs/commit/0fabb0979de2ebd7ae556d1225b6edc2315825ed

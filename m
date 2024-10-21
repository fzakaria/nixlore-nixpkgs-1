From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPython*: Deprecate and remove (buildPython* { ... }).override
Date: Mon, 21 Oct 2024 02:06:18 +0000
Message-ID: <333670.c2425410594@nixpkgs.nixlore.dev>
In-Reply-To: <333670@nixpkgs.nixlore.dev>
References: <333670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333670#issuecomment-2425410594
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oops! I forgot to check the `<pkg>.overrideDerivation` attribute.

> Bisect says that [58bfe74](https://github.com/NixOS/nixpkgs/commit/58bfe741230877e32be930a581bd2f89980b40d5) `buildPython*: Deprecate and remove (buildPython* { ... }).override` broke `python3Packages.pythonCatchConflictsHook.tests.catches-conflict-multiple-chains` eval on `master` as:
>
> ```
> $ nix-instantiate -A python3Packages.pythonCatchConflictsHook.tests.catches-conflict-multiple-chains
> error: attribute 'overrideDerivation' missing
>        at /tmp/z/nixpkgs/pkgs/development/interpreters/python/hooks/python-catch-conflicts-hook-tests.nix:41:36:
>            40|   # in order to test for a failing build, wrap it in a shell script
>            41|   expectFailure = build: errorMsg: build.overrideDerivation (old: {
>              |                                    ^
>            42|     builder = writeShellScript "test-for-failure" ''
> ```
Let's use `lib.overrideDerivation` instead.

Should `<pkg>.overrideDerivation` be necessary for packages not returned by `callPackage`, `stdenv.mkDerivation` should have already added the `overrideDerivation` attribute. TBH, I don't think the `<pkg>.overrideDerivation` attribute is necessary. Unlike `<pkg>.override`, `<pkg>.overrideAttrs` or `pkg`.overridePythonAttrs , `<pkg>.overrideDerivation`doesn't contain information besides the package itself, making `<pkg>.overrideDerivation` equivalent to `lib.overrideDerivation pkg`

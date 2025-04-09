From: "gkze" <gkze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitbutler: 0.14.13 -> 0.14.14
Date: Wed, 09 Apr 2025 01:17:06 +0000
Message-ID: <394186.c2788042200@nixpkgs.nixlore.dev>
In-Reply-To: <394186@nixpkgs.nixlore.dev>
References: <394186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394186#issuecomment-2788042200
X-GitHub-Login: gkze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting weird hash mismatches on `nixos-unstable`:
```bash
NIXPKGS_ALLOW_UNFREE=1 nix run --impure nixpkgs#gitbutler
error: hash mismatch in fixed-output derivation '/nix/store/cw7zli5dajk48pp27qfyrsk6vkqw3sj1-source.drv':
         specified: sha256-GBQNk31rgNgAntur5DjmG4CKWvwvbpfaT2T6H7XMHQ0=
            got:    sha256-4idp8Og+fSHAR9Wpplo9sdcM2RN0NNpdKc85de177/8=
error: 1 dependencies of derivation '/nix/store/9534fckkm6616jr5ky69h1lq6kxicj2w-gitbutler-0.14.14.drv' failed to build
```
I've tried fixing it with
```nix
gitbutler =
  let
    hash = "sha256-4idp8Og+fSHAR9Wpplo9sdcM2RN0NNpdKc85de177/8=";
  in
  prev.gitbutler.overrideAttrs (oldAttrs: rec {
    src = oldAttrs.src.override { inherit hash; };
    cargoDeps = prev.rustPlatform.fetchCargoVendor { inherit src hash; };
  });
```
But I can't find a way to override pnpmDeps, guessing because it's included as a nativeBuildInputs configHook, so it's not subject to overrideAttrs? Unfamiliar.

I'm on darwin. Would appreciate if I got pointed in the right direction. 🙏🏻

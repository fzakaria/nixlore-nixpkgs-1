From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.addMetaAttrs: use overrideAttrs when available
Date: Tue, 02 Sep 2025 19:23:09 +0000
Message-ID: <423615.c3246522644@nixpkgs.nixlore.dev>
In-Reply-To: <423615@nixpkgs.nixlore.dev>
References: <423615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423615#issuecomment-3246522644
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> OK, `envision` wasn't scary either. Inside of a `rootfs-builder` derivation, it passed derivations information through. I extracted that with `nix derivation show`.
>
> ```
> diff -U4 <(nix derivation show $drvBefore | jq) <(nix derivation show $drvAfter | jq)
> ```
>
> ```diff
>            "paths": [
>              "/nix/store/cngwgf1q9jxx6k5dgk9j91kvpqzymdj2-v4l-utils-1.30.1-dev",
>              "/nix/store/cngwgf1q9jxx6k5dgk9j91kvpqzymdj2-v4l-utils-1.30.1-dev"
>            ],
> -          "priority": 5
> +          "priority": 10
>          },
>          {
>            "paths": [
>              "/nix/store/b5r4kj91isan88a0sff3y5ax26vpxzsf-libxau-1.0.12-dev",
> ```
I see this in my diff (expectedly), but doing a `nix derivation show /nix/store/gky8cgkrq1z47kazqwkg18v9kh2575vh-envision-2.0.1-fhsenv-rootfs.drv | jq` still has the `__json` field collapsed -- am I missing an easier way to do this than extracting `__json` and then running that through `jq`?

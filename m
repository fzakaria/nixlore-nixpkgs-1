From: "seanrmurphy" <seanrmurphy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wrangler: init at 3.62.0
Date: Wed, 03 Jul 2024 07:51:48 +0000
Message-ID: <322573.rc1663706303@nixpkgs.nixlore.dev>
In-Reply-To: <322573.rc1663489285@nixpkgs.nixlore.dev>
References: <322573@nixpkgs.nixlore.dev> <322573.rc1663489285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322573#discussion_r1663706303
X-GitHub-Login: seanrmurphy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wr/wrangler/package.nix b/pkgs/by-name/wr/wrangler/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +  nativeBuildInputs = [
> +    nodejs
> +    pnpm_9.configHook
> +  ];
> +
> +  pnpmDeps = pnpm_9.fetchDeps {
> +    inherit (finalAttrs) pname version src;
> +    hash = "sha256-aTTaiGXm1WYwmy+ljUC9yO3qtvN20SA+24T83dWYrI0=";

> how do you determine the pnpmDeps hash?

I use my usual approach of inserting a bogus hash and letting the tools tell me the correct one - I probably should use a more adult approach ;-)

I changed it to this (just changed the first letter to `X`):

```
    hash = "sha256-XTTaiGXm1WYwmy+ljUC9yO3qtvN20SA+24T83dWYrI0=";
```

and got this output when I did a build:

```
error: hash mismatch in fixed-output derivation '/nix/store/l1qcljcgammj59kdx0ng7y0303798g7d-wrangler-pnpm-deps.drv':
         specified: sha256-XTTaiGXm1WYwmy+ljUC9yO3qtvN20SA+24T83dWYrI0=
            got:    sha256-aTTaiGXm1WYwmy+ljUC9yO3qtvN20SA+24T83dWYrI0=
```

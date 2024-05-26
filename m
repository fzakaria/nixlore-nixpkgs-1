From: "patka-123" <patka-123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] npm: add top-level attribute
Date: Sun, 26 May 2024 10:19:16 +0000
Message-ID: <306796.c2132165975@nixpkgs.nixlore.dev>
In-Reply-To: <306796@nixpkgs.nixlore.dev>
References: <306796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306796#issuecomment-2132165975
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Eval is broken because of:
> 
> ```
>        error: attribute 'npm' missing
> 
>        at /ofborg/checkout/3/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/ofborg-evaluator-4/pkgs/by-name/au/authentik/package.nix:69:46:
> 
>            68|       -c ./scripts/api-ts-config.yaml \
>            69|         --additional-properties=npmVersion=${nodejs.pkgs.npm.version} \
>              |                                              ^
>            70|         --git-repo-id authentik --git-user-id goauthentik
>        Did you mean one of np, nrm or pnpm?
> ```
> 
> How would you advise to fix this?

This is because the `authentik` package is added after Marsam made the PR that this one is based on. (so back then it wasn't yet a problem). The `authentik` package takes the `npm` package from the nodejs package set, which does no longer exist with the change from this PR.

If you change the [treafik package line](https://github.com/NixOS/nixpkgs/commit/3d9a9b12aba3cf57f3b42e411f08a6bcdba8850d#diff-86ee644112e0a99ea60652145645806d8f97705e8cbc492a64b7f06e25640c1fR69) to take the top level npm version I bet it would work again.

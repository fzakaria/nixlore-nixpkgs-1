From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql.withPackages: propagate out from dev output
Date: Sat, 19 Jul 2025 16:36:58 +0000
Message-ID: <425384.rc2217369068@nixpkgs.nixlore.dev>
In-Reply-To: <425384.rc2208085154@nixpkgs.nixlore.dev>
References: <425384@nixpkgs.nixlore.dev> <425384.rc2208085154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425384#discussion_r2217369068
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/generic.nix b/pkgs/servers/sql/postgresql/generic.nix
> @@ -671,6 +671,9 @@ let
>                substitute "${lib.getDev postgresql}/nix-support/pg_config.env" "$dev/nix-support/pg_config.env" \
>                  --replace-fail "${postgresql}" "$out" \
>                  --replace-fail "${postgresql.man}" "$out"
> +
> +              # populate nix-support/propagated-build-inputs
> +              eval fixupPhase

~~I already see the postgres team taking ownership of `pkgs.buildEnv`~~

First of all, how many packages are affected? I'm kinda wondering if we should get something out quickly.

I'm not entirely sure if I think it's reasonable to add support for multiple outputs to buildEnv and on top of that, though "having a multi-output derivation where one output happens to be an env" isn't too unreasonable. OTOH in that case further questions would be "how to do envs in multpiple outputs" or "how to decide which output gets the env" and the idea to just allow multiple outputs seem a little short-sighted, doesn't it?

I'm wondering, perhaps it might be an option to just create a single `buildEnv { paths = [ ... ]; }` and on top a derivation that takes care of the rest of the magic? I.e. creating a dev output, exposing the `withPackages` function etc..

Anyways, I'm not entirely sure how to proceed here. I'd rather not merge this hack (unless there's too much stuff we've broke).

WDYT?

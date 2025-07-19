From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql.withPackages: propagate out from dev output
Date: Sat, 19 Jul 2025 16:39:21 +0000
Message-ID: <425384.rc2217369616@nixpkgs.nixlore.dev>
In-Reply-To: <425384.rc2208085154@nixpkgs.nixlore.dev>
References: <425384@nixpkgs.nixlore.dev> <425384.rc2208085154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425384#discussion_r2217369616
X-GitHub-Login: wolfgangwalther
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

> First of all, how many packages are affected? I'm kinda wondering if we should get something out quickly.

The quick fix was already merged in #426048.

> Anyways, I'm not entirely sure how to proceed here. I'd rather not merge this hack.

Neither do I, currently working on a replacement in #426704, which I opened literally minutes ago ;)

This will not need any special magic for `buildEnv`.

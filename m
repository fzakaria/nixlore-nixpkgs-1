From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/paperless: set PAPERLESS_SECRET_KEY
Date: Sat, 21 Oct 2023 09:44:22 +0000
Message-ID: <261867.rc1367698161@nixpkgs.nixlore.dev>
In-Reply-To: <261867.patch.63ef0339923b@nixpkgs.nixlore.dev>
References: <261867@nixpkgs.nixlore.dev> <261867.patch.63ef0339923b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261867#discussion_r1367698161
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
> @@ -332,12 +332,28 @@ in
> [...]
> +          (
> +            umask 0377
> +            tr -dc A-Za-z0-9 < /dev/urandom | head -c64 | ${pkgs.moreutils}/bin/sponge '${secretKeyFile}'
> +          )
> +        fi
> +        export PAPERLESS_SECRET_KEY=$(cat '${secretKeyFile}')
> +        if [[ ! $PAPERLESS_SECRET_KEY ]]; then
> +          echo "PAPERLESS_SECRET_KEY is unset or empty, refusing to start."

```suggestion
          echo "PAPERLESS_SECRET_KEY is empty, refusing to start."
```
`PAPERLESS_SECRET_KEY` can never be unset at this point.

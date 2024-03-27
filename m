From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: force unaliased `rm` in default fixup (avoids prompt)
Date: Wed, 27 Mar 2024 23:51:55 +0000
Message-ID: <290775.rc1542160891@nixpkgs.nixlore.dev>
In-Reply-To: <290775.patch.c101440e1c7e@nixpkgs.nixlore.dev>
References: <290775@nixpkgs.nixlore.dev> <290775.patch.c101440e1c7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290775#discussion_r1542160891
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/strip.sh b/pkgs/build-support/setup-hooks/strip.sh
> @@ -87,7 +87,7 @@ stripDirs() {
>          # be stripped, so ignore specifically this code.
>          [[ "$exit_code" = 123 || -z "$exit_code" ]] || (cat "$striperr" 1>&2 && exit 1)
>  
> -        rm "$striperr"
> +        rm -f "$striperr"

-f also hides errors. I think a proper solution would be to unalias common aliases.

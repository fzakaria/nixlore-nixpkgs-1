From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: force unaliased `rm` in default fixup (avoids prompt)
Date: Sun, 31 Mar 2024 19:01:25 +0000
Message-ID: <290775.rc1545785125@nixpkgs.nixlore.dev>
In-Reply-To: <290775.rc1542160891@nixpkgs.nixlore.dev>
References: <290775@nixpkgs.nixlore.dev> <290775.rc1542160891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290775#discussion_r1545785125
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

I think we should rather remove all aliases in the beginning of genericBuild otherwise we could need to add ``\`` to potentially many program executions and the cost of rebuilding stdenv everytime.

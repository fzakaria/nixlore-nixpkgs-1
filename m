From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: force unaliased `rm` in default fixup (avoids prompt)
Date: Thu, 28 Mar 2024 00:32:19 +0000
Message-ID: <290775.rc1542179940@nixpkgs.nixlore.dev>
In-Reply-To: <290775.rc1542160891@nixpkgs.nixlore.dev>
References: <290775@nixpkgs.nixlore.dev> <290775.rc1542160891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290775#discussion_r1542179940
X-GitHub-Login: hraban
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

This would also solve the problem with `mv` and `cp` not letting a `-f` override a `-i` 👍  But it'd have to be local to the function, because we can't suddenly turn off a `alias rm='rm -i'` in someone's dev shell

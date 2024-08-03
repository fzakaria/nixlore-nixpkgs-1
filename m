From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] stdenv: only log hooks if $NIX_DEBUG >= 4
Date: Sat, 03 Aug 2024 17:08:30 +0000
Message-ID: <331560.rc1702848598@nixpkgs.nixlore.dev>
In-Reply-To: <331560.rc1702803256@nixpkgs.nixlore.dev>
References: <331560@nixpkgs.nixlore.dev> <331560.rc1702803256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331560#discussion_r1702848598
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -69,14 +121,14 @@ _logHook() {
>      shift 2
>  
>      if declare -F "$hookExpr" > /dev/null 2>&1; then
> -        nixLog "calling '$hookKind' function hook '$hookExpr'" "$@"
> +        nixInfoLog "calling '$hookKind' function hook '$hookExpr'" "$@"

Will do. I missed that comment.

From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: concatTo: fallback for non-__structuredAttrs derivations
Date: Sat, 17 Aug 2024 23:58:17 +0000
Message-ID: <334973.rc1720861528@nixpkgs.nixlore.dev>
In-Reply-To: <334973.rc1720844290@nixpkgs.nixlore.dev>
References: <334973@nixpkgs.nixlore.dev> <334973.rc1720844290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334973#discussion_r1720861528
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -400,8 +400,15 @@ concatTo() {
>                  -a*)
>                      targetref+=( "${nameref[@]}" ) ;;
>                  *)
> -                    # shellcheck disable=SC2206
> -                    targetref+=( ${nameref-} ) ;;
> +                    if [[ "$name" = *"Array" ]]; then
> +                        nixErrorLog "concatTo(): $name is not declared as array, treating as a singleton. This will become an error in future"

I think this is right, since `nixErrorLog` just spits something out on stderr. It might become structured logging in the future.

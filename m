From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: concatTo: fallback for non-__structuredAttrs derivations
Date: Sat, 17 Aug 2024 22:43:14 +0000
Message-ID: <334973.rc1720845144@nixpkgs.nixlore.dev>
In-Reply-To: <334973.rc1720844290@nixpkgs.nixlore.dev>
References: <334973@nixpkgs.nixlore.dev> <334973.rc1720844290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334973#discussion_r1720845144
X-GitHub-Login: wolfgangwalther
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

Ah, just read this:

> making it output a warning instead of failing (using log level "error", otherwise I couldn't see the warning without extra flags...):

Hm.. `nixErrorLog` is not used anywhere in nixpkgs right now. Although.. none of the other log functions are used either, except for `nixTalkativeLog` and `nixWarnLog` directly inside `generic/setup.sh`.

This makes me wonder whether this is really the right "tool" to use?

With my arguments in https://github.com/NixOS/nixpkgs/pull/335110#issuecomment-2295013291, maybe we should just silently apply the fallback here and do all the warnings / errors *only* on the nix-level?

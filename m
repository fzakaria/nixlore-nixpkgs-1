From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: concatTo: fallback for non-__structuredAttrs derivations
Date: Thu, 15 Aug 2024 23:49:21 +0000
Message-ID: <334973.rc1719124296@nixpkgs.nixlore.dev>
In-Reply-To: <334973.rc1719122085@nixpkgs.nixlore.dev>
References: <334973@nixpkgs.nixlore.dev> <334973.rc1719122085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334973#discussion_r1719124296
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -400,8 +400,14 @@ concatTo() {
> [...]
> +                    if [[ "$name" = *"Array" ]]; then
> +                        nixErrorLog "concatTo(): $name is not declared as array, treating as a singleton. This will become an error in future"
> +                        targetref+=( "${nameref-}" )
> +                    else
> +                        # shellcheck disable=SC2206
> +                        targetref+=( ${nameref-} )
> +                    fi
> +                    ;;

The Bash looks fine to me. Is there any chance we could make the warning happen at evaluation time so it’s more visible?

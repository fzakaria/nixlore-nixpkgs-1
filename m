From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: concatTo: fallback for non-__structuredAttrs derivations
Date: Sun, 18 Aug 2024 20:29:08 +0000
Message-ID: <334973.rc1721050957@nixpkgs.nixlore.dev>
In-Reply-To: <334973.rc1719122085@nixpkgs.nixlore.dev>
References: <334973@nixpkgs.nixlore.dev> <334973.rc1719122085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334973#discussion_r1721050957
X-GitHub-Login: SomeoneSerge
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

Sorry I didn't reply before the merge, I was away. I agree to some extend, and I did start with treating the input as just a string. But then I do hope to remove this branch maybe after a release, and the intent of reintroducing this branch was to mimic exactly what the old implementation was doing so... I guess it's OK we merged it the way it was

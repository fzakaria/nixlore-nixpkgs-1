From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] auto-patchelf: refactor structuredAttrs support
Date: Tue, 10 Sep 2024 07:53:38 +0000
Message-ID: <340858.rc1751449166@nixpkgs.nixlore.dev>
In-Reply-To: <340858.patch.bc0395ee6f99@nixpkgs.nixlore.dev>
References: <340858@nixpkgs.nixlore.dev> <340858.patch.bc0395ee6f99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340858#discussion_r1751449166
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -409,8 +409,10 @@ concatTo() {
>                          # Reproduces https://github.com/NixOS/nixpkgs/pull/318614/files#diff-7c7ca80928136cfc73a02d5b28350bd900e331d6d304857053ffc9f7beaad576L359
>                          targetref+=( ${nameref+"${nameref[@]}"} )
>                      else
> +                        set -o noglob
>                          # shellcheck disable=SC2206
>                          targetref+=( ${nameref-} )
> +                        set +o noglob

You can use `local -` to make shell options local to the function call. Technically, this requires Bash 4.4, but see #340765.

https://www.gnu.org/software/bash/manual/html_node/Bash-Builtins.html#index-local:~:text=If%20name%20is%20,local%20is%20invoked

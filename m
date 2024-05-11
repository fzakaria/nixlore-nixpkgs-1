From: "IlyaNiklyaev" <IlyaNiklyaev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: don't use system rm and mktemp
Date: Sat, 11 May 2024 17:46:02 +0000
Message-ID: <310195.rc1597484488@nixpkgs.nixlore.dev>
In-Reply-To: <310195.rc1596153618@nixpkgs.nixlore.dev>
References: <310195@nixpkgs.nixlore.dev> <310195.rc1596153618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310195#discussion_r1597484488
X-GitHub-Login: IlyaNiklyaev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/cc-wrapper.sh b/pkgs/build-support/cc-wrapper/cc-wrapper.sh
> @@ -246,8 +247,8 @@ if [[ -e @out@/nix-support/cc-wrapper-hook ]]; then
>  fi
>  
>  if (( "${NIX_CC_USE_RESPONSE_FILE:-@use_response_file_by_default@}" >= 1 )); then
> -    responseFile=$(mktemp "${TMPDIR:-/tmp}/cc-params.XXXXXX")
> -    trap 'rm -f -- "$responseFile"' EXIT
> +    responseFile=$(PATH=$path_utils mktemp "${TMPDIR:-/tmp}/cc-params.XXXXXX")
> +    trap 'PATH=$path_utils rm -f -- "$responseFile"' EXIT

I think I found a better solution: instead of playing with `$PATH` variable we may just call `rm` and `mktemp` via absolute paths like `@coreutils_bin@/bin/mktemp`. Also it makes our intent not to use system paths much clearer. I'll try this and return :)

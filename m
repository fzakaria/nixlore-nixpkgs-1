From: "IlyaNiklyaev" <IlyaNiklyaev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: Run `mktemp` before PATH is restored
Date: Mon, 03 Jun 2024 08:07:34 +0000
Message-ID: <316700.rc1623952918@nixpkgs.nixlore.dev>
In-Reply-To: <316700.patch.0722e67b31ec@nixpkgs.nixlore.dev>
References: <316700@nixpkgs.nixlore.dev> <316700.patch.0722e67b31ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316700#discussion_r1623952918
X-GitHub-Login: IlyaNiklyaev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/cc-wrapper.sh b/pkgs/build-support/cc-wrapper/cc-wrapper.sh
> @@ -236,6 +236,12 @@ if (( "${NIX_DEBUG:-0}" >= 1 )); then
>      printf "  %q\n" ${extraAfter+"${extraAfter[@]}"} >&2
>  fi
>  
> +# Uses mktemp so should be done before PATH is restored
> +if (( "${NIX_CC_USE_RESPONSE_FILE:-@use_response_file_by_default@}" >= 1 )); then
> +    responseFile=$(mktemp "${TMPDIR:-/tmp}/cc-params.XXXXXX")
> +    trap 'rm -f -- "$responseFile"' EXIT

As I can see `trap` will run `rm` from restored `PATH`. So this approach helps with `mktemp`, but not with `rm`.

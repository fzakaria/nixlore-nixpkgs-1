From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {stdenv,ninja}: add support for `NIX_LOAD_LIMIT`
Date: Fri, 02 Aug 2024 22:18:16 +0000
Message-ID: <328677.rc1702367108@nixpkgs.nixlore.dev>
In-Reply-To: <328677.patch.f76f312b9c4f@nixpkgs.nixlore.dev>
References: <328677@nixpkgs.nixlore.dev> <328677.patch.f76f312b9c4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328677#discussion_r1702367108
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -858,16 +858,28 @@ unset _HOST_PATH
> [...]
> +    fi
> +}
> 
>  NIX_BUILD_CORES="${NIX_BUILD_CORES:-1}"
> -if ((NIX_BUILD_CORES <= 0)); then
> -  guess=$(nproc 2>/dev/null || true)
> -  ((NIX_BUILD_CORES = guess <= 0 ? 1 : guess))
> +if test "$NIX_BUILD_CORES" -le 0; then

I think you can combine these two lines like you've done with `NIX_LOAD_LIMIT`.

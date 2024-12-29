From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] rustPlatform.maturinBuildHook: specify the interpreter name
Date: Sun, 29 Dec 2024 16:23:37 +0000
Message-ID: <365540.rc1899159235@nixpkgs.nixlore.dev>
In-Reply-To: <365540.patch.5e06bab18773@nixpkgs.nixlore.dev>
References: <365540@nixpkgs.nixlore.dev> <365540.patch.5e06bab18773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365540#discussion_r1899159235
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/hooks/maturin-build-hook.sh b/pkgs/build-support/rust/hooks/maturin-build-hook.sh
> @@ -12,6 +12,11 @@ maturinBuildHook() {
>          pushd "${buildAndTestSubdir}"
>      fi
>  
> +    # This is a huge hack, but it's the least invasive way
> +    # to get the required interpreter name for maturin.
> +    local interpreter_path="$(command -v python || command -v pypy3)"

maybe probe for `python3` instead of `python`? Just to make sure in case there is a python 2 in the env.

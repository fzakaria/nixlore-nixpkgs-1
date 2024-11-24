From: "kaleocheng" <kaleocheng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: 0.3.12 -> 0.4.4
Date: Sun, 24 Nov 2024 06:15:19 +0000
Message-ID: <354969.rc1855374257@nixpkgs.nixlore.dev>
In-Reply-To: <354969.rc1855240270@nixpkgs.nixlore.dev>
References: <354969@nixpkgs.nixlore.dev> <354969.rc1855240270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354969#discussion_r1855374257
X-GitHub-Login: kaleocheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ol/ollama/package.nix b/pkgs/by-name/ol/ollama/package.nix
> @@ -180,10 +181,15 @@ goBuild {
>    );
>  
>    preBuild = ''
> -    # disable uses of `git`, since nix removes the git directory
> -    export OLLAMA_SKIP_PATCHING=true
>      # build llama.cpp libraries for ollama
> -    go generate ./...
> +    make -j 5

don't know such var we can use.  $NIX_BUILD_CORES looks good!

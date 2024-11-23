From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: 0.3.12 -> 0.4.4
Date: Sat, 23 Nov 2024 18:05:54 +0000
Message-ID: <354969.rc1855240270@nixpkgs.nixlore.dev>
In-Reply-To: <354969.patch.3f631d658b12@nixpkgs.nixlore.dev>
References: <354969@nixpkgs.nixlore.dev> <354969.patch.3f631d658b12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354969#discussion_r1855240270
X-GitHub-Login: abysssol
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

This should probably be changed to be proportional to the available cores.

```suggestion
    make -j "$(nproc)"
```

It may be better to use fewer than the total thread count.

```suggestion
    threads="$(nproc)"
    make -j $((threads * 3 / 4))
```

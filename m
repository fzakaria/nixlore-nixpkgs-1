From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rtfm: 0.5.0 -> 0.6.0
Date: Wed, 05 Feb 2025 10:46:49 +0000
Message-ID: <378466.rc1942644859@nixpkgs.nixlore.dev>
In-Reply-To: <378466.patch.e6f734247301@nixpkgs.nixlore.dev>
References: <378466@nixpkgs.nixlore.dev> <378466.patch.e6f734247301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378466#discussion_r1942644859
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rt/rtfm/package.nix b/pkgs/by-name/rt/rtfm/package.nix
> @@ -2,52 +2,74 @@
> [...]
> +      --replace-fail 'shards install' 'true'
>    '';
>  
> -  shardsFile = ./shards.nix;
> -  copyShardDeps = true;
> +  preBuild = ''
> +    cd lib/gi-crystal && shards build -Dpreview_mt --release --no-debug
> +    cd ../.. && mkdir bin/ && cp lib/gi-crystal/bin/gi-crystal bin/

```suggestion
    cd lib/gi-crystal
    shards build -Dpreview_mt --release --no-debug
    cd ../..
    mkdir bin/
    cp lib/gi-crystal/bin/gi-crystal bin/
```

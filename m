From: "sund3RRR" <sund3RRR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] collision: fix build, update
Date: Fri, 17 May 2024 07:04:21 +0000
Message-ID: <312290.rc1604444224@nixpkgs.nixlore.dev>
In-Reply-To: <312290.patch.18d8d7757abe@nixpkgs.nixlore.dev>
References: <312290@nixpkgs.nixlore.dev> <312290.patch.18d8d7757abe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312290#discussion_r1604444224
X-GitHub-Login: sund3RRR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/collision/default.nix b/pkgs/applications/misc/collision/default.nix
> @@ -10,18 +10,39 @@
> [...]
> +    rm lib/gi-crystal
> +    cp -rL lib lib-mut
> +    chmod -R +w lib-mut
> +    rm -rf lib
> +    mv lib-mut lib
> +  '';
> +
>    shardsFile = ./shards.nix;

I discussed about gi-crystal in this [PR](https://github.com/NixOS/nixpkgs/pull/305484)
Shortly, using gi-crystal as a nix dependency is a bad idea, because gi-crystal is not backwards compatible and its version must match the version in the shard.lock
But buildCrystalPackage doesn't run `shards install` command, so you need to build it manually
```suggestion
  preBuild = ''
    cd lib/gi-crystal && shards build -Dpreview_mt --release --no-debug
    cd ../.. && mkdir bin/ && cp lib/gi-crystal/bin/gi-crystal bin/
  '';
```

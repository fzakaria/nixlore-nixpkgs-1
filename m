From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefly-iii: Streamlined Derivation
Date: Tue, 25 Jun 2024 19:50:48 +0000
Message-ID: <322199.rc1653475385@nixpkgs.nixlore.dev>
In-Reply-To: <322199.patch.42b1bc89a230@nixpkgs.nixlore.dev>
References: <322199@nixpkgs.nixlore.dev> <322199.patch.42b1bc89a230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322199#discussion_r1653475385
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/firefly-iii/package.nix b/pkgs/by-name/fi/firefly-iii/package.nix
> @@ -1,52 +1,84 @@
> [...]
>  
>    postInstall = ''
>      mv $out/share/php/${pname}/* $out/
> -    rm -R $out/share $out/storage $out/bootstrap/cache $out/public
> -    cp -a ${assets} $out/public
> +    rm -R $out/share $out/storage $out/bootstrap/cache
>      ln -s ${dataDir}/storage $out/storage
>      ln -s ${dataDir}/cache $out/bootstrap/cache

We might want to delete the `node_modules` folder. As far as I'm aware it's not needed for the program, upstream packages also don't include it, and it takes up quite a lot of space.

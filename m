From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dc3dd: init at 7.3.1
Date: Mon, 01 Jan 2024 15:02:29 +0000
Message-ID: <277966.rc1439043217@nixpkgs.nixlore.dev>
In-Reply-To: <277966.rc1439041044@nixpkgs.nixlore.dev>
References: <277966@nixpkgs.nixlore.dev> <277966.rc1439041044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277966#discussion_r1439043217
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dc/dc3dd/package.nix b/pkgs/by-name/dc/dc3dd/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  buildInputs = [ perl538Packages.LocaleGettext ];
> +
> +  makeFlags = [
> +    "PREFIX=$out"
> +  ];
> +
> +  configurePlatforms = [ "build" ];

I was studying the Nix manual for **configurePlatforms** that provides **build**. According to the build information of the tool in [BlackArch](https://github.com/BlackArch/blackarch/blob/master/packages/dc3dd/PKGBUILD), I see that for non-i686 and non-x86_64, it invokes `./configure --build=arm`, so I'm thinking the correct usage for configure Platforms is to use it as `configurePlatforms = [ "build" ];`.

About `"PREFIX=$out"` in `makeFlags`, if it is by default set as `$out` when not set, I can delete it.

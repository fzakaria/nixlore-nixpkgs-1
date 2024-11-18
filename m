From: "uncenter" <uncenter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qsv: 0.131.1 -> 0.138.0, build simplification
Date: Mon, 18 Nov 2024 15:05:33 +0000
Message-ID: <356504.rc1846747635@nixpkgs.nixlore.dev>
In-Reply-To: <356504.patch.7ce39af03733@nixpkgs.nixlore.dev>
References: <356504@nixpkgs.nixlore.dev> <356504.patch.7ce39af03733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356504#discussion_r1846747635
X-GitHub-Login: uncenter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qs/qsv/package.nix b/pkgs/by-name/qs/qsv/package.nix
> @@ -21,19 +21,11 @@ rustPlatform.buildRustPackage {
> [...]
> -      "local-encoding-0.2.0" = "sha256-ThXYKr3u/n2kvINcyobB2Ayex2sNbJEOyyjZH993Z4U=";
> -      "polars-0.41.3" = "sha256-8xkcJgfKo7BzeBnR6XVdbcH9ZY9Kh4dcGFMmyA5LuQg=";
> -    };
> -  };
> +  useFetchCargoVendor = true;
> +  cargoHash = "sha256-tu9HCFAxmmYVgmJyHunBtGSqKGzwbX2vi6ju4cv33wc=";
>  
>    buildInputs =

```suggestion
  buildInputs = [
    file
    sqlite
    zstd
  ];
```

Sorry for another non-version related change, just good to simplify this package I think. See https://github.com/NixOS/nixpkgs/issues/354146, we no longer need to specify darwin framework to include!

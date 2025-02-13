From: "terlar" <terlar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.cyclonedx-python-lib: 7.6.2 -> 8.0.0
Date: Thu, 13 Feb 2025 11:47:43 +0000
Message-ID: <349381.c2656353355@nixpkgs.nixlore.dev>
In-Reply-To: <349381@nixpkgs.nixlore.dev>
References: <349381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349381#issuecomment-2656353355
X-GitHub-Login: terlar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wrong place, got tripped out by the title, I will put it in the correct place #375144 
> @fabaff: This broke checkov, it is possible to work around by pinning the version:
> ```
> pkgs.checkov.overridePythonAttrs {
>   dependencies = map (pkg:
>     if pkg.pname == "cyclonedx-python-lib" then
>       pkg.overrideAttrs (old: rec {
>         name = builtins.replaceStrings [ old.version ] [ version ] old.name;
>         version = "7.6.2";
>         src = pkgs.fetchFromGitHub {
>           owner = "CycloneDX";
>           repo = "cyclonedx-python-lib";
>           tag = "v${version}";
>           hash = "sha256-nklizCiu7Nmynjd5WU5oX/v2TWy9xFVF4GkmCwFKZLI=";
>         };
>       })
>     else
>       pkg
>   ) pkgs.checkov.dependencies;
> }
> ```
> 
> They have it pinned to the older version https://github.com/bridgecrewio/checkov/blob/main/Pipfile#L69
> 
> The question is how do we handle these local dependency limitations. Do we create a new `cyclonedx-python-lib_7`, do we inline it inside the `checkov` package or do we try to patch it to work?

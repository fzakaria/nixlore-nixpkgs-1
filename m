From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Convert elm-review from node2nix to buildNpmPackage
Date: Mon, 28 Oct 2024 07:32:11 +0000
Message-ID: <351767.rc1818499389@nixpkgs.nixlore.dev>
In-Reply-To: <351767.rc1818292949@nixpkgs.nixlore.dev>
References: <351767@nixpkgs.nixlore.dev> <351767.rc1818292949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351767#discussion_r1818499389
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/elm/packages/elm-review/default.nix b/pkgs/development/compilers/elm/packages/elm-review/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    rev = "v${version}";
> +    hash = "sha256-+RF1D1gTsZlxE+Pe29T11TT6bWkt17bX7MX0YjBUPcI=";
> +  };
> +
> +  npmDepsHash = "sha256-suNOrGhHoAopBnIar8+HNUk4xwDtFq1gj3GvN2tD5l0=";
> +
> +  postPatch = ''
> +    sed -i '/elm-tooling install/d' package.json

good catch. definitely it must be these ad hoc patches which do string manipulations.

@zupo what I usually do when working on these ugly patches is to cat the files I'm patching to stdout. Then if something fails I look into the stdout which includes content after the patches.

In general for these patches in the json I recommend not removing them but replacing them with explicit no ops (that's what functions in the lib are doing).

So I would recomend you replace the script in place with something like `echo 'skipping elm-tooling install'`

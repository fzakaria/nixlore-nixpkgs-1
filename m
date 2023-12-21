From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] `pkgs/by-name`: Enable gradual migration checks and add `run-local.sh`
Date: Thu, 21 Dec 2023 19:16:51 +0000
Message-ID: <274591.rc1434420318@nixpkgs.nixlore.dev>
In-Reply-To: <274591.rc1434415794@nixpkgs.nixlore.dev>
References: <274591@nixpkgs.nixlore.dev> <274591.rc1434415794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274591#discussion_r1434420318
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/README.md b/pkgs/by-name/README.md
> @@ -112,12 +112,11 @@ There's some limitations as to which packages can be defined using this structur
> [...]
> -The tool can be run locally using
> +You can locally emulate the CI check using
>  
> -```bash
> -nix-build -A tests.nixpkgs-check-by-name
> -result/bin/nixpkgs-check-by-name .
>  ```
> +$ ./pkgs/test/nixpkgs-check-by-name/scripts/run-local.sh master

`run-local.sh` is indeed a script only for maintainers, but there's also `fetch-tool.sh` next to it, which is used by both `run-local.sh` and CI, so that wouldn't strictly be a maintainer script.

I guess `run-local.sh` could be in `maintainers/scripts`, while `fetch-tool.sh` could stay in `pkgs/test/nixpkgs-check-by-name/scripts`, though then they're a bit far apart, and the `pkgs/by-name` implementation is already split into like 5 different places.

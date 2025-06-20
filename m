From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vectorcode.chromadb: enable check phase
Date: Fri, 20 Jun 2025 07:12:45 +0000
Message-ID: <417811.rc2158220001@nixpkgs.nixlore.dev>
In-Reply-To: <417811.rc2157806207@nixpkgs.nixlore.dev>
References: <417811@nixpkgs.nixlore.dev> <417811.rc2157806207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417811#discussion_r2158220001
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/vectorcode/package.nix b/pkgs/by-name/ve/vectorcode/package.nix
> @@ -45,7 +46,51 @@ let
> [...]
>          ];
> -        doCheck = false;
> +
> +        pytestFlags = [
> +          # This package sometimes has issues running multiple tests in parallel.
> +          # ValueError: An instance of Chroma already exists for ephemeral with different settings
> +          "--numprocesses=1"
> +        ];

> Please remove this and disable the affected test instead. No other package in nixpkgs resorts to this flag.

Sorry, but this statement is explicitly false.

- First, sometimes, it is necessary to limit the max number of processes (`numpyro` can use 200GB of RAM on a system with ~80 cores, so we capped the number of processes to 8).
- More importantly, a significant number of packages **just cannot have** `pytest-xdist` enabled **at all**. Their tests just crumble when ran in parallel for various reasons.
This is the reason you don't often see `--numprocesses=1`: `pytest-xdist` is simply not added to `nativeBuildInputs`.

In this case, as we are overriding a package, it is easier to add `-n 1` to `pytestFlags` rather than filtering out `pytest-xdist` from `nativeBuildInputs`.

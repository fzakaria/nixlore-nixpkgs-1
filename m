From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vectorcode.chromadb: enable check phase
Date: Fri, 20 Jun 2025 01:17:05 +0000
Message-ID: <417811.rc2157858982@nixpkgs.nixlore.dev>
In-Reply-To: <417811.rc2157806207@nixpkgs.nixlore.dev>
References: <417811@nixpkgs.nixlore.dev> <417811.rc2157806207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417811#discussion_r2157858982
X-GitHub-Login: sarahec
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

Please remove this and disable the affected test instead. No other package in nixpkgs resorts to this flag.

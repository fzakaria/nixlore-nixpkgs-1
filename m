From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vectorcode.chromadb: enable check phase
Date: Fri, 20 Jun 2025 00:11:48 +0000
Message-ID: <417811.rc2157806207@nixpkgs.nixlore.dev>
In-Reply-To: <417811.patch.3cf4c4b9dd48@nixpkgs.nixlore.dev>
References: <417811@nixpkgs.nixlore.dev> <417811.patch.3cf4c4b9dd48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417811#discussion_r2157806207
X-GitHub-Login: MattSturgeon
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

Are the concurrency issues also on the base package? Should I move this to [pkgs/development/python-modules/chromadb/default.nix](https://github.com/NixOS/nixpkgs/blob/9541941f0405c4d1145923a436b205458d0b4d2a/pkgs/development/python-modules/chromadb/default.nix) ?

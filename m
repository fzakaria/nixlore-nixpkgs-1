From: "momeemt" <momeemt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zxpy: 1.6.3 -> 1.6.4
Date: Sat, 25 Jan 2025 03:20:45 +0000
Message-ID: <373098.rc1929449235@nixpkgs.nixlore.dev>
In-Reply-To: <373098.rc1912474002@nixpkgs.nixlore.dev>
References: <373098@nixpkgs.nixlore.dev> <373098.rc1912474002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373098#discussion_r1929449235
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zx/zxpy/package.nix b/pkgs/by-name/zx/zxpy/package.nix
> @@ -2,35 +2,25 @@
> [...]
> -  fetchpatch,
>    deterministic-uname,
>  }:
> -
> -python3.pkgs.buildPythonApplication rec {
> +let
> +  version = "1.6.4";
> +in

I see, I understand your point. However, I think that `rec` should always be avoided because reevaluation occurs and leads to confusion by `rec`, is true to some extent. How an above expression is often seen in the programming languages include `let ~ in`, for example OCaml.
But I don't have enough experience with nixpkgs, so could you let me know if there's anything I'm misunderstanding?

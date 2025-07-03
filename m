From: "Liamolucko" <Liamolucko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yosys*: cleanup, update
Date: Thu, 03 Jul 2025 01:35:56 +0000
Message-ID: <397611.rc2181322616@nixpkgs.nixlore.dev>
In-Reply-To: <397611.patch.5c40143e100d@nixpkgs.nixlore.dev>
References: <397611@nixpkgs.nixlore.dev> <397611.patch.5c40143e100d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397611#discussion_r2181322616
X-GitHub-Login: Liamolucko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yo/yosys/package.nix b/pkgs/by-name/yo/yosys/package.nix
> @@ -105,28 +110,45 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +        pp: with pp; [
> +          click
> +        ]
> +      ))
> +      (boost.override {
> +        enablePython = true;
> +        python = python3;
> +      })

`python3.pkgs.boost` should also work here.

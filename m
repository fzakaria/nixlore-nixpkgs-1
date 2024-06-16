From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] SPAdes: refactor
Date: Sun, 16 Jun 2024 17:05:58 +0000
Message-ID: <320317.rc1641921393@nixpkgs.nixlore.dev>
In-Reply-To: <320317.patch.355b07c2a18c@nixpkgs.nixlore.dev>
References: <320317@nixpkgs.nixlore.dev> <320317.patch.355b07c2a18c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320317#discussion_r1641921393
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spades/package.nix b/pkgs/by-name/sp/spades/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +    python3
> +  ];
> +
> +  doCheck = true;
> +
> +  sourceRoot = "SPAdes-${finalAttrs.version}/src";
> +
> +  env.CXXFLAGS = toString [

`env` is configure phase. Follow phases order:

https://nixos.org/manual/nixpkgs/stable/#sec-stdenv-phases

(Move it to before build phase)

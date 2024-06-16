From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] SPAdes: refactor
Date: Sun, 16 Jun 2024 20:46:29 +0000
Message-ID: <320317.rc1641976586@nixpkgs.nixlore.dev>
In-Reply-To: <320317.rc1641921393@nixpkgs.nixlore.dev>
References: <320317@nixpkgs.nixlore.dev> <320317.rc1641921393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320317#discussion_r1641976586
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

`env` being environment variable. `CXXFLAGS` is part of 'configuration' of build, hence configure phase.

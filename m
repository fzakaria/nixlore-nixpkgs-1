From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nlopt: fix build, python3Packages.nlopt: init, nlopt: 2.7.1 -> 2.10.0
Date: Mon, 07 Apr 2025 20:12:12 +0000
Message-ID: <392544.rc2031941695@nixpkgs.nixlore.dev>
In-Reply-To: <392544.patch.43a09052f125@nixpkgs.nixlore.dev>
References: <392544@nixpkgs.nixlore.dev> <392544.patch.43a09052f125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392544#discussion_r2031941695
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/nlopt/default.nix b/pkgs/development/libraries/nlopt/default.nix
> @@ -2,50 +2,148 @@
> [...]
>      homepage = "https://nlopt.readthedocs.io/en/latest/";
> +    changelog = "https://github.com/stevengj/nlopt/releases/tag/v${finalAttrs.version}";
>      description = "Free open-source library for nonlinear optimization";
> -    license = lib.licenses.lgpl21Plus;
> -    hydraPlatforms = lib.platforms.linux;
> +    license = if withoutLuksanSolvers then lib.licenses.mit else lib.licenses.lgpl21Plus;
> +    platforms = lib.platforms.all;
> +    maintainers = [ lib.maintainers.bengsparks ];

Nice! More maintainers = more good :)

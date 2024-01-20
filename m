From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mealie: init at 1.2.0
Date: Sat, 20 Jan 2024 21:58:32 +0000
Message-ID: <278454.rc1460674723@nixpkgs.nixlore.dev>
In-Reply-To: <278454.patch.aeb79caaf67e@nixpkgs.nixlore.dev>
References: <278454@nixpkgs.nixlore.dev> <278454.patch.aeb79caaf67e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278454#discussion_r1460674723
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/mealie/package.nix b/pkgs/by-name/me/mealie/package.nix
> @@ -0,0 +1,103 @@
> [...]
> +    ./mealie_statedir.patch
> +    ./mealie_init_db.patch
> +    ./mealie_logger.patch
> +  ];
> +
> +  nativeBuildInputs = [
> +    python3Packages.poetry-core
> +    python3.pkgs.pythonRelaxDepsHook

You do not want to mix python3.pkgs and python3Packages as they could point to different pythons if overwrites are done incorrect, resulting in strange bugs and mismatches. Please choose either.

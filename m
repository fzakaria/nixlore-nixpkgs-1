From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.aiosonos: init at 0.1.9
Date: Sun, 23 Mar 2025 22:15:44 +0000
Message-ID: <392060.rc2009271323@nixpkgs.nixlore.dev>
In-Reply-To: <392060.patch.bda104f29a9e@nixpkgs.nixlore.dev>
References: <392060@nixpkgs.nixlore.dev> <392060.patch.bda104f29a9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392060#discussion_r2009271323
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiosonos/default.nix b/pkgs/development/python-modules/aiosonos/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    tag = version;
> +    hash = "sha256-15zGeYspuWR5w1yGHXfXhmUeV4p+/jhXrnkZ98XW/LI=";
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace-fail 'version = "0.0.0"' 'version = "${version}"' \
> +      --replace-fail "--cov" ""

Why do we need to remove this if we don't run any tests anyway?

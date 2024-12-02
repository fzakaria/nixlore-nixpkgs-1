From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] decasify: init at 0.8.0
Date: Mon, 02 Dec 2024 20:34:24 +0000
Message-ID: <355894.rc1866572957@nixpkgs.nixlore.dev>
In-Reply-To: <355894.rc1866544379@nixpkgs.nixlore.dev>
References: <355894@nixpkgs.nixlore.dev> <355894.rc1866544379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355894#discussion_r1866572957
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/decasify/package.nix b/pkgs/by-name/de/decasify/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +    "out"
> +    "doc"
> +    "man"
> +    "dev"
> +  ];
> +
> +  enableParallelBuilding = true;
> +

> I don't understand why people use nix-update-script for simple packages that use standard GitHub tags / releases - how does that makes a difference for the common updating scripts like nix-update and nixpkgs-update?

The biggest reason would be that it allows the package to be updated with [./maintainers/scripts/update.nix](https://github.com/NixOS/nixpkgs/blob/master/maintainers/scripts/update.nix). It also usually results in more consistent updates from nixpkgs-review/r-ryantm as you're not longer depending on other repositories to update the package with Repology, or nixpkgs-review supporting other attributes you use like `cargoHash`, `pnpmDeps`, etc. (`nix-update` is much better at this)

Edit: Also I'm not really sure why this PR was merged so soon after this approval...probably should've given OP a chance to add this if they wanted to, *especially* the test

From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] decasify: init at 0.8.0
Date: Mon, 02 Dec 2024 23:22:10 +0000
Message-ID: <355894.rc1866758663@nixpkgs.nixlore.dev>
In-Reply-To: <355894.rc1866544379@nixpkgs.nixlore.dev>
References: <355894@nixpkgs.nixlore.dev> <355894.rc1866544379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355894#discussion_r1866758663
X-GitHub-Login: doronbehar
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

> > I don't understand why people use nix-update-script for simple packages that use standard GitHub tags / releases - how does that makes a difference for the common updating scripts like nix-update and nixpkgs-update?
> 
> The biggest reason would be that it allows the package to be updated with [./maintainers/scripts/update.nix](https://github.com/NixOS/nixpkgs/blob/master/maintainers/scripts/update.nix?rgh-link-date=2024-12-02T20%3A34%3A24Z). It also usually results in more consistent updates from nixpkgs-review/r-ryantm as you're not longer depending on other repositories to update the package with Repology, or nixpkgs-review supporting other attributes you use like `cargoHash`, `pnpmDeps`, etc. (`nix-update` is much better at this)

Evidently `nixpkgs-update` is updating packages based on GitHub releases, and for sure it has no issues with Rust packages that has a `cargoHash`. Perhaps it doesn't support updating hashes of `pnpmDeps`, but that is not an issue for this package. That `update.nix` script is pretty good, but still since `nix-update` is better I'd still not bother adding an `updateScript` for a trivial case like this.

> Edit: Also I'm not really sure why this PR was merged so soon after this approval...probably should've given OP a chance to add this if they wanted to, _especially_ the test

The `passthru.tests.version` attribute is not so bad, but for classic standard packages like this [`versioncheckhook`](https://nixos.org/manual/nixpkgs/stable/#versioncheckhook) is better, as also [claimed by the docs](https://nixos.org/manual/nixpkgs/unstable/#var-passthru-tests-packages), see also a slightly thorough comparison being worked on [here](https://github.com/NixOS/nixpkgs/pull/348025). Due to that, I thought it is not worth it to wait for 1+ more day for CI just for adding these attributes. The maintainer of course is welcome to do any of the above in a separate PR.

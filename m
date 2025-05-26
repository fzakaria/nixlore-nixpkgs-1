From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.itables: init at 2.4.0
Date: Mon, 26 May 2025 11:56:05 +0000
Message-ID: <411065.rc2107181318@nixpkgs.nixlore.dev>
In-Reply-To: <411065.rc2107151402@nixpkgs.nixlore.dev>
References: <411065@nixpkgs.nixlore.dev> <411065.rc2107151402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411065#discussion_r2107181318
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/itables/default.nix b/pkgs/development/python-modules/itables/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +  env.HATCH_BUILD_NO_HOOKS = true;
> +
> +  # The pyproject.toml shipped with the sources doesn't install anything,
> +  # as the paths in the pypi tarball are not the same as in the repo checkout.
> +  # We exclude itables_for_dash here, as it's missing the .dist-info dir
> +  # plumbing to be discoverable, and should be its own package anyways.
> +  postInstall = ''
> +    cp -R itables itables_for_dash $out/${python.sitePackages}/

I thought `install` could work with directories (or at least a regex). Isn't it the case?

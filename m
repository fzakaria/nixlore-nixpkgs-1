From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.ezyrb: cleanup, fix build
Date: Tue, 18 Mar 2025 08:40:37 +0000
Message-ID: <390341.rc2000479709@nixpkgs.nixlore.dev>
In-Reply-To: <390341.rc2000477894@nixpkgs.nixlore.dev>
References: <390341@nixpkgs.nixlore.dev> <390341.rc2000477894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390341#discussion_r2000479709
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydmd/default.nix b/pkgs/development/python-modules/pydmd/default.nix
> @@ -1,64 +1,70 @@
> [...]
> -      matplotlib
> -      numpy
> -      scipy
> -      ezyrb
> -    ];
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace-fail "setuptools-git-versioning>=2.0,<3" "setuptools-git-versioning"

No, as this is not a runtime dependency, but a `build-system`'s one.

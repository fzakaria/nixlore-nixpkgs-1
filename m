From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.python-{watcherclient,zaqarclient,zunclient}: init
Date: Sun, 25 Aug 2024 12:38:31 +0000
Message-ID: <331610.rc1730327993@nixpkgs.nixlore.dev>
In-Reply-To: <331610.patch.d9ebc910b23a@nixpkgs.nixlore.dev>
References: <331610@nixpkgs.nixlore.dev> <331610.patch.d9ebc910b23a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331610#discussion_r1730327993
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-watcherclient/default.nix b/pkgs/development/python-modules/python-watcherclient/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +
> +  build-system = [
> +    openstackdocstheme
> +    pbr
> +    setuptools
> +    sphinxcontrib-apidoc
> +    sphinxHook
> +  ];

```suggestion
  build-system = [
    pbr
    setuptools
  ];
  
  nativeBuildInputs = [
    openstackdocstheme
    sphinxcontrib-apidoc
    sphinxHook
  ];
```
`build-system` corresponds to `build-system` in pyproject.toml, and `setup_requires` in setup.py.
https://opendev.org/openstack/python-watcherclient/src/commit/56e47c38e209010bbd9f3250ee959efaa47e61dd/setup.py#L19

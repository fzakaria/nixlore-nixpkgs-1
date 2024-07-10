From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python312Packages.craft-providers: 1.24.0 -> 1.24.1
Date: Wed, 10 Jul 2024 14:09:24 +0000
Message-ID: <325601.rc1672350744@nixpkgs.nixlore.dev>
In-Reply-To: <325601.patch.6b4f23015cff@nixpkgs.nixlore.dev>
References: <325601@nixpkgs.nixlore.dev> <325601.patch.6b4f23015cff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325601#discussion_r1672350744
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/keyring_24/default.nix b/pkgs/development/python-modules/keyring_24/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +    hash = "sha256-wzJ7b/r8DovvvbWXys20ko/+XBIS92RfGG5tmVeomNs=";
> +  };
> +
> +  nativeBuildInputs = [
> +    installShellFiles
> +    setuptools-scm
> +    shtab
> +  ];

```suggestion
  nativeBuildInputs = [
    installShellFiles
    shtab
  ];
  
  build-system = [
    setuptools
    setuptools-scm
  ];
```
Could you use `build-system` and `dependencies` instead?
https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#buildpythonpackage-parameters-buildpythonpackage-parameters

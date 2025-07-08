From: "jherland" <jherland@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytorch-tabnet: init at 4.1.0
Date: Tue, 08 Jul 2025 08:53:27 +0000
Message-ID: <418462.rc2191891843@nixpkgs.nixlore.dev>
In-Reply-To: <418462.rc2191385684@nixpkgs.nixlore.dev>
References: <418462@nixpkgs.nixlore.dev> <418462.rc2191385684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418462#discussion_r2191891843
X-GitHub-Login: jherland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytorch-tabnet/default.nix b/pkgs/development/python-modules/pytorch-tabnet/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +    tag = "v${version}";
> +    hash = "sha256-WyNGgAkNn5CaEuHWQ6Fjnvnrp+KONnxUQudd5ckvcsM=";
> +  };
> +
> +  # Modernize poetry build setup
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace-fail 'requires = ["poetry>=0.12"]' 'requires = ["poetry-core"]' \

I don't think `pythonRelaxDeps` works in this case. Both of the entries I need to replace are in the `[build-system]` section of the `pyproject.toml`, and are necessary to build the wheel in the first place. `pythonRelaxDeps` on the other hand only applies to the dependencies declared inside built wheel, AFAICS.

Quoting `doc/languages-frameworks/python.section.md`:
> The `pythonRelaxDepsHook` has no effect on build time dependencies, such as
> those specified in `build-system`. If a package requires incompatible build
> time dependencies, they should be removed in `postPatch` through
> `substituteInPlace` or similar.

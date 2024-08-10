From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sphinxcontrib-moderncmakedomain init at 3.29.0
Date: Sat, 10 Aug 2024 00:08:31 +0000
Message-ID: <305426.rc1712408577@nixpkgs.nixlore.dev>
In-Reply-To: <305426.patch.c2a6507f0591@nixpkgs.nixlore.dev>
References: <305426@nixpkgs.nixlore.dev> <305426.patch.c2a6507f0591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305426#discussion_r1712408577
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinxcontrib-moderncmakedomain/default.nix b/pkgs/development/python-modules/sphinxcontrib-moderncmakedomain/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    pname = "sphinxcontrib_moderncmakedomain";
> +    hash = "sha256-NYfe8kH/JXfQu+8RgQoILp3sG3ij1LSgZiQLXz3BtbI=";
> +  };
> +
> +  nativeBuildInputs = [
> +    hatchling
> +    sphinx
> +  ];

```suggestion
  build-system = [ hatchling ];
  
  dependencies = [ sphinx ];
```
We use `build-system` and `dependencies` for python dependencies.
https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#buildpythonpackage-parameters-buildpythonpackage-parameters

Also, following the upstream, `sphinx` should go to `dependencies`.
https://github.com/scikit-build/moderncmakedomain/blob/b4cdb0089ad40189f4cffeab7f859265da599336/pyproject.toml#L40-L42

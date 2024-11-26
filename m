From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.outlines: 0.0.46 -> 0.1.4
Date: Tue, 26 Nov 2024 07:01:16 +0000
Message-ID: <357313.rc1857911405@nixpkgs.nixlore.dev>
In-Reply-To: <357313.rc1848640430@nixpkgs.nixlore.dev>
References: <357313@nixpkgs.nixlore.dev> <357313.rc1848640430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357313#discussion_r1857911405
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/outlines-core/default.nix b/pkgs/development/python-modules/outlines-core/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +    setuptools-scm
> +  ];
> +
> +  dependencies = [
> +    interegular
> +    jsonschema
> +  ];
> +

But it unnecessarily bloats the `drv`'s closure and increases the probability of build failures, since the derivation will be broken if one of its dependencies are broken. I don't think it's likely that they will get used in the  future -- upstream split the `outlines` package into `outlines` and `outlines-core` and these are probably remnants of the split. `outlines-core` is primarily a Rust package, they added a thin Python API, so that Rust implementation can be used in the `outlines` Python package.

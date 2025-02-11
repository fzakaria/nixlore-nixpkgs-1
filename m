From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] python312Packages.dask: 2024.12.1 -> 2025.1.0; various fixes
Date: Tue, 11 Feb 2025 22:03:40 +0000
Message-ID: <381082.rc1951672649@nixpkgs.nixlore.dev>
In-Reply-To: <381082.rc1951611034@nixpkgs.nixlore.dev>
References: <381082@nixpkgs.nixlore.dev> <381082.rc1951611034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381082#discussion_r1951672649
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dask/default.nix b/pkgs/development/python-modules/dask/default.nix
> @@ -27,168 +26,127 @@
> [...]
> +    packaging
> +    partd
> +    pyyaml
> +    importlib-metadata
> +    toolz
> +  ];
> +
> +  optional-dependencies = lib.fix (self: {

Apparently no, `rec` is not enough: it gives an infinite recursion.

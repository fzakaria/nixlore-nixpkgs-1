From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-render-docs: move pytestCheckHook to nativeCheckInputs
Date: Thu, 13 Feb 2025 00:29:31 +0000
Message-ID: <381177.rc1953597618@nixpkgs.nixlore.dev>
In-Reply-To: <381177.rc1952097014@nixpkgs.nixlore.dev>
References: <381177@nixpkgs.nixlore.dev> <381177.rc1952097014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381177#discussion_r1953597618
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-render-docs/package.nix b/pkgs/by-name/ni/nixos-render-docs/package.nix
> @@ -38,9 +38,12 @@ python.pkgs.buildPythonApplication rec {
> [...]
> -    pytestCheckHook
> +  nativeCheckInputs = [
> +    python.pkgs.pytestCheckHook
> +  ];
> +
> +  nativeBuildInputs = [
> +    python.pkgs.setuptools
>    ];

You're right! Thanks for the suggestion.

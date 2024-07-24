From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] python312Packages.python-apt: 2.7.6 -> 2.8.0
Date: Wed, 24 Jul 2024 15:23:33 +0000
Message-ID: <329667.rc1690014479@nixpkgs.nixlore.dev>
In-Reply-To: <329667.patch.b96905432904@nixpkgs.nixlore.dev>
References: <329667@nixpkgs.nixlore.dev> <329667.patch.b96905432904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329667#discussion_r1690014479
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sn/snapcraft/package.nix b/pkgs/by-name/sn/snapcraft/package.nix
> @@ -5,26 +5,49 @@
> [...]
>    stdenv,
>  }:
> -python3Packages.buildPythonApplication rec {
> +
> +let
> +  python = python3.override {
> +    packageOverrides = self: super: {
> +      pydantic = self.pydantic_1;

This line can even be removed once https://github.com/NixOS/nixpkgs/pull/329679 is merged.

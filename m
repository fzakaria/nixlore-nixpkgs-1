From: "FrothyMarrow" <FrothyMarrow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] asm-lsp: add support for darwin
Date: Thu, 26 Sep 2024 10:35:29 +0000
Message-ID: <344556.rc1776806899@nixpkgs.nixlore.dev>
In-Reply-To: <344556.patch.430ac7426fe9@nixpkgs.nixlore.dev>
References: <344556@nixpkgs.nixlore.dev> <344556.patch.430ac7426fe9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344556#discussion_r1776806899
X-GitHub-Login: FrothyMarrow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/asm-lsp/package.nix b/pkgs/by-name/as/asm-lsp/package.nix
> @@ -18,13 +22,16 @@ rustPlatform.buildRustPackage {
> [...]
> -  nativeBuildInputs = [
> -    pkg-config
> -  ];
> +  nativeBuildInputs =
> +    [
> +      pkg-config
> +    ]
> +    ++ lib.optionals stdenv.buildPlatform.isDarwin [

Dependencies such as libraries/frameworks need to be added to `buildInputs`. You can find more information [here](https://nixos.org/manual/nixpkgs/stable/#ssec-stdenv-dependencies).

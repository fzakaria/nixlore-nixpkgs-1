From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix.nix: Support new Nix 2.20 command syntax
Date: Tue, 05 Dec 2023 13:47:46 +0000
Message-ID: <271423.rc1415641682@nixpkgs.nixlore.dev>
In-Reply-To: <271423.rc1414843782@nixpkgs.nixlore.dev>
References: <271423@nixpkgs.nixlore.dev> <271423.rc1414843782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271423#discussion_r1415641682
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/nix.nix b/nixos/modules/config/nix.nix
> @@ -109,13 +109,17 @@ let
>          if pkgs.stdenv.hostPlatform != pkgs.stdenv.buildPlatform then ''
>            echo "Ignoring validation for cross-compilation"
>          ''
> -        else ''
> +        else
> +        let
> +          showCommand = if isNixAtLeast "2.20pre" then "config show" else "show-config";

Sorry, had a typo and doesn't seem that important.

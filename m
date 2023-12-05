From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix.nix: Support new Nix 2.20 command syntax
Date: Tue, 05 Dec 2023 04:03:10 +0000
Message-ID: <271423.rc1414843782@nixpkgs.nixlore.dev>
In-Reply-To: <271423.patch.2d0f4a7ec190@nixpkgs.nixlore.dev>
References: <271423@nixpkgs.nixlore.dev> <271423.patch.2d0f4a7ec190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271423#discussion_r1414843782
X-GitHub-Login: infinisil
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

```suggestion
          # With Nix >= 2.20, `nix config show` is deprecated in favor of `nix config show`, see https://github.com/NixOS/nixpkgs/issues/271146 
          showCommand = if isNixAtLeast "2.20pre" then "config show" else "show-config";
```

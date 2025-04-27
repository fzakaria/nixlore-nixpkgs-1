From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/top-level/stage.nix: move most nixpkgs sets to variants
Date: Sun, 27 Apr 2025 08:03:44 +0000
Message-ID: <400351.rc2062519916@nixpkgs.nixlore.dev>
In-Reply-To: <400351.patch.14386224a137@nixpkgs.nixlore.dev>
References: <400351@nixpkgs.nixlore.dev> <400351.patch.14386224a137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400351#discussion_r2062519916
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
> @@ -189,8 +189,39 @@ let
> [...]
> +      pkgs = overlay self super;
> +    in
> +    if config."${configOption}" then
> +      pkgs
> +    else
> +      lib.mapAttrs (
> +        name: _: throw "${name} ${type} is not available, please enable config.${configOption}"
> +      ) pkgs;

This complicated function is still here and is now only used once.

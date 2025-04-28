From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/top-level/stage.nix: move most nixpkgs sets to variants
Date: Mon, 28 Apr 2025 05:42:48 +0000
Message-ID: <400351.rc2062922026@nixpkgs.nixlore.dev>
In-Reply-To: <400351.rc2062519916@nixpkgs.nixlore.dev>
References: <400351@nixpkgs.nixlore.dev> <400351.rc2062519916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400351#discussion_r2062922026
X-GitHub-Login: RossComputerGuy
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

Ok, removed

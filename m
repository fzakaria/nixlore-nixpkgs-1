From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wstunnel: 9.6.2 -> 9.7.0
Date: Tue, 18 Jun 2024 12:39:04 +0000
Message-ID: <319516.rc1644396741@nixpkgs.nixlore.dev>
In-Reply-To: <319516.rc1640438320@nixpkgs.nixlore.dev>
References: <319516@nixpkgs.nixlore.dev> <319516.rc1640438320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319516#discussion_r1644396741
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wstunnel.nix b/nixos/modules/services/networking/wstunnel.nix
> @@ -1,123 +1,152 @@
> [...]
> -      default = {};
> +    extraArgs = lib.mkOption {
> +      description = ''
> +        Extra command line arguments to pass to `wstunnel`.
> +        Attributes of the form `argName = true;` will be translated to `--argName`,
> +        and `argName = \"value\"` to `--argName value`.
> +      '';
> +      type = with lib.types; attrsOf (either str bool);

Let's do this when we actually need it, I don't think we have a use for the other types right now.

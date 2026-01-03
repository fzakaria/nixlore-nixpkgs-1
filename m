From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/speechd: add settings
Date: Sat, 03 Jan 2026 02:24:57 +0000
Message-ID: <380361.rc2658655576@nixpkgs.nixlore.dev>
In-Reply-To: <380361.patch.4d23848ad079@nixpkgs.nixlore.dev>
References: <380361@nixpkgs.nixlore.dev> <380361.patch.4d23848ad079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380361#discussion_r2658655576
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/accessibility/speechd.nix b/nixos/modules/services/accessibility/speechd.nix
> @@ -7,23 +7,84 @@
> [...]
> +      '';
> +      example = ''
> +        AddModule "module_name" "module_binary" "module_config"
> +      '';
> +    };
> +
> +    modules = mkOption {
> +      type = with lib.types; attrsOf lines;

Please use a submodule to make the option mergeable.

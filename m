From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/direnv: fix silent option
Date: Fri, 18 Apr 2025 14:54:44 +0000
Message-ID: <398717.rc2050738023@nixpkgs.nixlore.dev>
In-Reply-To: <398717.patch.482863a71ad6@nixpkgs.nixlore.dev>
References: <398717@nixpkgs.nixlore.dev> <398717.patch.482863a71ad6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398717#discussion_r2050738023
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/direnv.nix b/nixos/modules/programs/direnv.nix
> @@ -72,11 +72,34 @@ in
>          '';
>        };
>      };
> +
> +    settings = lib.mkOption {
> +      type = lib.types.attrsOf lib.types.anything;

Stricter type would make sense here, e.g. `(pkgs.formats.toml {}).type`.
Then you can also use `(pkgs.formats.toml {}).generate` to generate the config file.

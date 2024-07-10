From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix: Install git if flake support is enabled
Date: Wed, 10 Jul 2024 17:53:57 +0000
Message-ID: <326020.rc1672730029@nixpkgs.nixlore.dev>
In-Reply-To: <326020.rc1672727841@nixpkgs.nixlore.dev>
References: <326020@nixpkgs.nixlore.dev> <326020.rc1672727841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326020#discussion_r1672730029
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/nix.nix b/nixos/modules/config/nix.nix
> @@ -386,5 +387,12 @@ in
>          )
>        );
>      };
> +
> +    # Enable git if flake support is enabled
> +    programs.git = mkIf (builtins.match ".*flakes.*" cfg.extraOptions != null) ({
> +      enable = mkOverride 1400 true; # mkOptionDefault is 1500, mkDefault is 1000

I also don't quite understand why you're setting `package` here at all. Why not leave that to whatever people set via their own `programs.git.package`?

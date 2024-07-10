From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix: Install git if flake support is enabled
Date: Wed, 10 Jul 2024 16:03:50 +0000
Message-ID: <326020.rc1672587217@nixpkgs.nixlore.dev>
In-Reply-To: <326020.rc1671617145@nixpkgs.nixlore.dev>
References: <326020@nixpkgs.nixlore.dev> <326020.rc1671617145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326020#discussion_r1672587217
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/nix.nix b/nixos/modules/config/nix.nix
> @@ -386,5 +386,11 @@ in
>          )
>        );
>      };
> +
> +    # Enable git if flake support is enabled
> +    programs.git = mkIf (builtins.match ".*flakes.*" != null) {
> +      enable = true;
> +      package = lib.mkDefault pkgs.gitMinimal;

The problem is, when people enable flake and enable git, they install `gitMinimal`. If people only enable git, they install `git`:

https://github.com/NixOS/nixpkgs/blob/655a58a72a6601292512670343087c2d75d859c1/nixos/modules/programs/git.nix#L12-L14

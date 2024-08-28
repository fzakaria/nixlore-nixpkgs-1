From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/foot: init
Date: Wed, 28 Aug 2024 14:50:54 +0000
Message-ID: <333390.rc1734838525@nixpkgs.nixlore.dev>
In-Reply-To: <333390.patch.89f10dc1a8b5@nixpkgs.nixlore.dev>
References: <333390@nixpkgs.nixlore.dev> <333390.patch.89f10dc1a8b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333390#discussion_r1734838525
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/foot/default.nix b/nixos/modules/programs/foot/default.nix
> @@ -0,0 +1,92 @@
> [...]
> +
> +    enableBashIntegration = lib.mkEnableOption "foot bash integration" // {
> +      enable = true;
> +      example = false;
> +    };
> +
> +    enableFishIntegration = lib.mkEnableOption "foot fish integration" // {
> +      enable = config.programs.fish.enable;

I do not think there is significant difference between `default = config.programs.fish.enable` and `default = true`.  The former needs to disable build sandbox for manual.  Is there a reason you insist on using the former?

Same for zsh

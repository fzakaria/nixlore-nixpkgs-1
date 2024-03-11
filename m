From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nh: init
Date: Mon, 11 Mar 2024 09:14:19 +0000
Message-ID: <294923.rc1519365725@nixpkgs.nixlore.dev>
In-Reply-To: <294923.patch.1d84c76f5c4f@nixpkgs.nixlore.dev>
References: <294923@nixpkgs.nixlore.dev> <294923.patch.1d84c76f5c4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294923#discussion_r1519365725
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/nh.nix b/nixos/modules/programs/nh.nix
> @@ -0,0 +1,93 @@
> [...]
> +      {
> +        assertion = (config.nh.flake != null) -> !(lib.hasSuffix ".nix" config.nh.flake);
> +        message = "nh.flake must be a directory, not a nix file";
> +      }
> +
> +      # Not strictly required, but the user probably doesn't want 2 gc services
> +      {
> +        assertion = config.programs.nh.clean.enable -> !config.nix.gc.automatic;

better as a warning?

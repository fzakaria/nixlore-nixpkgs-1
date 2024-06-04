From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tailscale: add extraSetFlags to configure daemon
Date: Tue, 04 Jun 2024 22:08:04 +0000
Message-ID: <309551.rc1626655743@nixpkgs.nixlore.dev>
In-Reply-To: <309551.rc1623663389@nixpkgs.nixlore.dev>
References: <309551@nixpkgs.nixlore.dev> <309551.rc1623663389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309551#discussion_r1626655743
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tailscale.nix b/nixos/modules/services/networking/tailscale.nix
> @@ -61,12 +61,21 @@ in {
> [...]
>      };
>  
> +    extraSetFlags = mkOption {
> +      description = "Extra flags to pass to {command}`tailscale set`.";
> +      type = types.listOf types.str;
> +      default = [];
> +      example = ["--advertise-exit-node"];
> +    };

I've took a 2nd look at the condition inside of extraUpFlags and I think this is correct now.

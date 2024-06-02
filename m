From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tailscale: add extraSetFlags to configure daemon
Date: Sun, 02 Jun 2024 22:29:14 +0000
Message-ID: <309551.rc1623663389@nixpkgs.nixlore.dev>
In-Reply-To: <309551.patch.81a58be20b46@nixpkgs.nixlore.dev>
References: <309551@nixpkgs.nixlore.dev> <309551.patch.81a58be20b46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309551#discussion_r1623663389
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

I am not convinced that we need the second option. If you once logged into tailscale via headscale, the up command also works as expected.

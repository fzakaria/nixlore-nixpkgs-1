From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/garage: Adding LoadCredential and default rpc_bind_addr
Date: Wed, 09 Oct 2024 20:04:34 +0000
Message-ID: <300100.rc1794159668@nixpkgs.nixlore.dev>
In-Reply-To: <300100.patch.8ea634670dd0@nixpkgs.nixlore.dev>
References: <300100@nixpkgs.nixlore.dev> <300100.patch.8ea634670dd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300100#discussion_r1794159668
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/garage.nix b/nixos/modules/services/web-servers/garage.nix
> @@ -36,6 +36,12 @@ in
> [...]
>      };
> 
> +    systemdLoadCredential = mkOption {
> +      type = types.listOf types.str;
> +      default = [];
> +      description = "Optional load credential for systemd. Useful if you want to use sops or agenix to manage your secrets.";
> +    };
> +

If this just passes these values directly to systemd, I don't see too much value with this.

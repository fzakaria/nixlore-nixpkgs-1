From: "dpc" <dpc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fedimint: 0.5.1 -> 0.7.1
Date: Fri, 09 May 2025 02:42:38 +0000
Message-ID: <397967.rc2080810686@nixpkgs.nixlore.dev>
In-Reply-To: <397967.rc2079211036@nixpkgs.nixlore.dev>
References: <397967@nixpkgs.nixlore.dev> <397967.rc2079211036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397967#discussion_r2080810686
X-GitHub-Login: dpc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/fedimintd.nix b/nixos/modules/services/networking/fedimintd.nix
> @@ -49,49 +49,83 @@ let
> [...]
> +          };
> +        };
> +        ui = {
> +          openFirewall = mkOption {
> +            type = types.bool;
> +            default = false;
> +            description = "Opens TCP port in firewall for built-in UI";
> +          };

Theoretically... if someone was to host it behind an external load balancer/SSL termination, etc. there might want it, so doing it mostly to keep it the same as other ports.

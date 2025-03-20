From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] homepage-dashboard: 0.10.9 -> 1.0.4
Date: Thu, 20 Mar 2025 06:01:47 +0000
Message-ID: <391235.rc2004873050@nixpkgs.nixlore.dev>
In-Reply-To: <391235.patch.737bf8c806de@nixpkgs.nixlore.dev>
References: <391235@nixpkgs.nixlore.dev> <391235.patch.737bf8c806de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391235#discussion_r2004873050
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/homepage-dashboard.nix b/nixos/modules/services/misc/homepage-dashboard.nix
> @@ -192,80 +192,53 @@ in
> [...]
> +        ExecStart = lib.getExe cfg.package;
> +        Restart = "on-failure";
>        };
>  
> -      networking.firewall = lib.mkIf cfg.openFirewall {
> -        allowedTCPPorts = [ cfg.listenPort ];
> -      };
> +      preStart = ''

Perhaps moving those comments out?

From: "jwillikers" <jwillikers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/timekpr: init at 0.5.8
Date: Tue, 22 Jul 2025 02:46:45 +0000
Message-ID: <419487.rc2220880218@nixpkgs.nixlore.dev>
In-Reply-To: <419487.rc2163255020@nixpkgs.nixlore.dev>
References: <419487@nixpkgs.nixlore.dev> <419487.rc2163255020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419487#discussion_r2220880218
X-GitHub-Login: jwillikers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/timekpr.nix b/nixos/modules/services/security/timekpr.nix
> @@ -0,0 +1,44 @@
> +{ pkgs, lib, config, ... }:
> +let
> +  cfg = config.services.timekpr;
> +  targetBaseDir = "/var/lib/timekpr";
> +  timekprUser = "root";
> +  timekprGroup = "root";

I can double check systemd permissions, but I'm skeptical that running a service that manages user processes as anything other than root will be effective. The unit file itself looks quite simple, so reproducing it in Nix should work well.

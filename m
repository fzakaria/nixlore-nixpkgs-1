From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tailscale: make resolvconf package depending on enablement of module
Date: Thu, 25 Jan 2024 14:50:51 +0000
Message-ID: <283618.rc1466489476@nixpkgs.nixlore.dev>
In-Reply-To: <283618.rc1465688172@nixpkgs.nixlore.dev>
References: <283618@nixpkgs.nixlore.dev> <283618.rc1465688172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283618#discussion_r1466489476
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tailscale.nix b/nixos/modules/services/networking/tailscale.nix
> @@ -74,11 +74,10 @@ in {
>      systemd.services.tailscaled = {
>        wantedBy = [ "multi-user.target" ];
>        path = [
> -        config.networking.resolvconf.package # for configuring DNS in some configs
> -        pkgs.procps     # for collecting running services (opt-in feature)
> -        pkgs.getent     # for `getent` to look up user shells
> -        pkgs.kmod       # required to pass tailscale's v6nat check

Good question, I removed it again

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/clash-verge: enable serviceModule by default
Date: Mon, 23 Dec 2024 03:09:25 +0000
Message-ID: <363005.rc1895191289@nixpkgs.nixlore.dev>
In-Reply-To: <363005.patch.6817299f3834@nixpkgs.nixlore.dev>
References: <363005@nixpkgs.nixlore.dev> <363005.patch.6817299f3834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363005#discussion_r1895191289
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/clash-verge.nix b/nixos/modules/programs/clash-verge.nix
> @@ -37,13 +42,19 @@
> [...]
> -        group = "root";
> -        capabilities = "cap_net_bind_service,cap_net_admin=+ep";
> -        source = "${lib.getExe cfg.package}";
> +      systemd.services.clash-verge = {
> +        enable = true;
> +        description = "Clash Verge Service Mode";
> +        serviceConfig = {
> +          ExecStart = "${cfg.package}/bin/clash-verge-service";

This should be using lib.getExe

From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/lubelogger: init
Date: Sun, 18 Aug 2024 18:30:29 +0000
Message-ID: <335653.rc1721034950@nixpkgs.nixlore.dev>
In-Reply-To: <335653.patch.a2c91ba68e7a@nixpkgs.nixlore.dev>
References: <335653@nixpkgs.nixlore.dev> <335653.patch.a2c91ba68e7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335653#discussion_r1721034950
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/lubelogger.nix b/nixos/modules/services/web-apps/lubelogger.nix
> @@ -0,0 +1,94 @@
> [...]
> +      description = "Lubeloger is a self-hosted vehicle maintenance and fuel mileage tracker";
> +
> +      after = [ "network.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +
> +      environment.DOTNET_CONTENTROOT = "/var/lib/${cfg.dataDir}";
> +
> +      serviceConfig = {

I imagine we'd want more hardening here as well, though I don't use the software myself atm

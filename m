From: "LuNeder" <LuNeder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] porn-vault: init at 0.30.0-rc.11
Date: Fri, 15 Nov 2024 17:12:57 +0000
Message-ID: <355785.rc1844205296@nixpkgs.nixlore.dev>
In-Reply-To: <355785.rc1842013028@nixpkgs.nixlore.dev>
References: <355785@nixpkgs.nixlore.dev> <355785.rc1842013028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355785#discussion_r1844205296
X-GitHub-Login: LuNeder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/porn-vault.nix b/nixos/modules/services/web-apps/porn-vault.nix
> @@ -0,0 +1,269 @@
> [...]
> +
> +    environment.etc = mkIf cfg.config.enable {
> +      "porn-vault/config.json".source = configFormat.generate "config.json" cfg.config.settings;
> +    };
> +
> +    networking.firewall = lib.mkIf cfg.openFirewall {
> +      allowedTCPPorts = [ cfg.port ];
> +      allowedUDPPorts = [ cfg.port ];

Seems to work fine without it for me

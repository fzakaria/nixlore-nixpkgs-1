From: "LuNeder" <LuNeder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] porn-vault: init at 0.30.0-rc.11
Date: Fri, 15 Nov 2024 02:05:46 +0000
Message-ID: <355785.rc1843099143@nixpkgs.nixlore.dev>
In-Reply-To: <355785.rc1843080245@nixpkgs.nixlore.dev>
References: <355785@nixpkgs.nixlore.dev> <355785.rc1843080245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355785#discussion_r1843099143
X-GitHub-Login: LuNeder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/porn-vault.nix b/nixos/modules/services/web-apps/porn-vault.nix
> @@ -0,0 +1,266 @@
> [...]
> +        ProtectKernelTunables = true;
> +        ProtectSystem = true;
> +        RestrictNamespaces = true;
> +        RestrictSUIDSGID = true;
> +        Restart = "on-failure";
> +        RestartSec = 0;
> +      };
> +      wantedBy = mkIf cfg.autoStart [ "multi-user.target" ];

Does it also need network.target if it can run entirely offline on localhost:3000?

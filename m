From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] porn-vault: init at 0.30.0-rc.11
Date: Fri, 15 Nov 2024 01:31:40 +0000
Message-ID: <355785.rc1843080245@nixpkgs.nixlore.dev>
In-Reply-To: <355785.r2437468389@nixpkgs.nixlore.dev>
References: <355785@nixpkgs.nixlore.dev> <355785.r2437468389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355785#discussion_r1843080245
X-GitHub-Login: getchoo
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

```suggestion
      wantedBy = mkIf cfg.autoStart [ "multi-user.target" ];
      wants  = [ "network.target" ];
```
Assuming it needs the network

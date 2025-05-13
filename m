From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] taguette: init at 1.4.1, nixos/taguette: init
Date: Tue, 13 May 2025 21:36:01 +0000
Message-ID: <406742.rc2087671089@nixpkgs.nixlore.dev>
In-Reply-To: <406742.patch.13a681af8bea@nixpkgs.nixlore.dev>
References: <406742@nixpkgs.nixlore.dev> <406742.patch.13a681af8bea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406742#discussion_r2087671089
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/taguette.nix b/nixos/modules/services/web-apps/taguette.nix
> @@ -0,0 +1,160 @@
> [...]
> +          ];
> +          LoadCredential = [
> +            "admin_password:${cfg.adminPasswordFile}"
> +          ];
> +          DynamicUser = true;
> +          PrivateTmp = "yes";
> +          Restart = "on-failure";
> +        };

Can you add some hardening options (you can use `systemd-analyze security`)? This service is exposed to the internet, it should ideally be hardened.

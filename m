From: "TheArcaneBrony" <TheArcaneBrony@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] draupnir: init at 2.0.0
Date: Sun, 21 Jul 2024 08:44:14 +0000
Message-ID: <274052.rc1685685269@nixpkgs.nixlore.dev>
In-Reply-To: <274052.rc1655043095@nixpkgs.nixlore.dev>
References: <274052@nixpkgs.nixlore.dev> <274052.rc1655043095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274052#discussion_r1685685269
X-GitHub-Login: TheArcaneBrony
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/draupnir.nix b/nixos/modules/services/matrix/draupnir.nix
> @@ -0,0 +1,305 @@
> [...]
> +                  readOnly = true;
> +                  description = ''
> +                    Whether to use `pantalaimon` for E2E encryption. Enabled if `services.draupnir.pantalaimon.enable` is `true`.
> +                  '';
> +                };
> +                username = lib.mkOption {
> +                  type = lib.types.str;
> +                  default = cfg.pantalaimon.username;

Did some digging, I remember what it's for: that's the part that ends up in the Draupnir config file... I think it might be better to drop that section and define `services.draupnir.settings.pantalaimon` in the `config` section?

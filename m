From: "TheArcaneBrony" <TheArcaneBrony@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] draupnir: init at 2.0.0
Date: Sun, 21 Jul 2024 12:50:30 +0000
Message-ID: <274052.rc1685732727@nixpkgs.nixlore.dev>
In-Reply-To: <274052.rc1655043095@nixpkgs.nixlore.dev>
References: <274052@nixpkgs.nixlore.dev> <274052.rc1655043095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274052#discussion_r1685732727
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

This is what I ended up doing, and it seems to work as intended while involving a lot less code :)

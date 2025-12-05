From: "duament" <duament@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dawarich: init at 0.37.3, nixos/dawarich: init
Date: Fri, 05 Dec 2025 05:51:17 +0000
Message-ID: <423867.rc2591494250@nixpkgs.nixlore.dev>
In-Reply-To: <423867.patch.b0cb5d3e8f52@nixpkgs.nixlore.dev>
References: <423867@nixpkgs.nixlore.dev> <423867.patch.b0cb5d3e8f52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423867#discussion_r2591494250
X-GitHub-Login: duament
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/dawarich.nix b/nixos/modules/services/web-apps/dawarich.nix
> @@ -0,0 +1,685 @@
> [...]
> +          '';
> +        };
> +      };
> +
> +      package = lib.mkPackageOption pkgs "dawarich" { };
> +
> +      extraConfig = lib.mkOption {
> +        type = lib.types.attrs;

Should be `attrsOf str` or `attrsOf (nullOr (oneOf [ str path package ])`. https://github.com/NixOS/nixpkgs/blob/2ec33b1c5c862b67e9f1115cbcc41983d44a2f88/nixos/lib/systemd-unit-options.nix#L352-L358

From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] taguette: init at 1.4.1, nixos/taguette: init
Date: Tue, 13 May 2025 21:22:25 +0000
Message-ID: <406742.rc2087654150@nixpkgs.nixlore.dev>
In-Reply-To: <406742.patch.13a681af8bea@nixpkgs.nixlore.dev>
References: <406742@nixpkgs.nixlore.dev> <406742.patch.13a681af8bea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406742#discussion_r2087654150
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/taguette.nix b/nixos/modules/services/web-apps/taguette.nix
> @@ -0,0 +1,160 @@
> [...]
> +
> +      openFirewall = lib.mkEnableOption "firewall passthrough for Taguette";
> +    };
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    # Override the `settings` with custom config options
> +    services.taguette.settings = opt.settings.default;

As written, this forces the user to use `mkForce` to set its settings:
```suggestion
    services.taguette.settings = lib.mapAttrs (_: lib.mkDefault) opt.settings.default;
```

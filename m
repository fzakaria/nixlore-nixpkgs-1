From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] taguette: init at 1.4.1, nixos/taguette: init
Date: Tue, 13 May 2025 21:29:27 +0000
Message-ID: <406742.rc2087662861@nixpkgs.nixlore.dev>
In-Reply-To: <406742.rc2087654150@nixpkgs.nixlore.dev>
References: <406742@nixpkgs.nixlore.dev> <406742.rc2087654150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406742#discussion_r2087662861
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

Ah, you use `mkDefault` in `services.taguette.settings.default`... This is unexpected.

I _believe_ it's more common to apply it when setting the options (I've never seen it done your way).

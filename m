From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zwave-js-ui: init at 9.27.8; nixos/zwave-js-ui: init module
Date: Mon, 13 Jan 2025 16:31:42 +0000
Message-ID: <336623.rc1913475123@nixpkgs.nixlore.dev>
In-Reply-To: <336623.patch.d7ba3b54d828@nixpkgs.nixlore.dev>
References: <336623@nixpkgs.nixlore.dev> <336623.patch.d7ba3b54d828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336623#discussion_r1913475123
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/zwave-js-ui.nix b/nixos/modules/services/home-automation/zwave-js-ui.nix
> @@ -0,0 +1,105 @@
> [...]
> +      };
> +    };
> +  };
> +  config = mkIf cfg.enable {
> +    systemd.services.zwave-js-ui = {
> +      environment = {
> +        STORE_DIR = "%S/zwave-js-ui";
> +        ZWAVEJS_EXTERNAL_CONFIG = "%S/zwave-js-ui/.config-db";

These could be migrated into `cfg.settings` to expose the value on search.nixos.org and the manual. If they must not be changed, because the module does not support it, you could set them `readOnly`. But at least in that case we'd offer the introspection into the service configuration.

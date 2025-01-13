From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zwave-js-ui: init at 9.27.8; nixos/zwave-js-ui: init module
Date: Mon, 13 Jan 2025 13:12:09 +0000
Message-ID: <336623.rc1913171718@nixpkgs.nixlore.dev>
In-Reply-To: <336623.patch.d7ba3b54d828@nixpkgs.nixlore.dev>
References: <336623@nixpkgs.nixlore.dev> <336623.patch.d7ba3b54d828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336623#discussion_r1913171718
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/zwave-js-ui.nix b/nixos/modules/services/home-automation/zwave-js-ui.nix
> @@ -0,0 +1,84 @@
> [...]
> +    };
> +  };
> +  config = mkIf cfg.enable {
> +    systemd.services.zwave-js-ui = {
> +      environment = {
> +        STORE_DIR = "/var/lib/zwave-js-ui";
> +        ZWAVEJS_EXTERNAL_CONFIG = "/var/lib/zwave-js-ui/.config-db";
> +      };

Add support for passing environment variables. This could be `services.zwave-js-ui.settings`, and example options could be host and port. The `settings` option should reference this page:

https://zwave-js.github.io/zwave-js-ui/#/guide/env-vars

```suggestion
-     };
+     } // cfg.settings;

From: "cdombroski" <cdombroski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zwave-js-ui: init at 9.27.8; nixos/zwave-js-ui: init module
Date: Mon, 13 Jan 2025 17:54:18 +0000
Message-ID: <336623.rc1913582861@nixpkgs.nixlore.dev>
In-Reply-To: <336623.rc1913475123@nixpkgs.nixlore.dev>
References: <336623@nixpkgs.nixlore.dev> <336623.rc1913475123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336623#discussion_r1913582861
X-GitHub-Login: cdombroski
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

Can you point me somewhere that describes how to do this? I can't seem to find anything allows both defined and arbitrary keys in an option attribute set

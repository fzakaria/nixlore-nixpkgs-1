From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zwave-js-ui: init at 9.27.8; nixos/zwave-js-ui: init module
Date: Sat, 07 Sep 2024 07:58:04 +0000
Message-ID: <336623.rc1747998422@nixpkgs.nixlore.dev>
In-Reply-To: <336623.patch.d7ba3b54d828@nixpkgs.nixlore.dev>
References: <336623@nixpkgs.nixlore.dev> <336623.patch.d7ba3b54d828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336623#discussion_r1747998422
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/zwave-js-ui.nix b/nixos/modules/services/home-automation/zwave-js-ui.nix
> @@ -0,0 +1,44 @@
> [...]
> +    ];
> +    systemd.services.zwave-js-ui = {
> +      environment = {
> +        STORE_DIR = cfg.store;
> +        ZWAVEJS_EXTERNAL_CONFIG = "${cfg.store}/.config-db";
> +      };
> +      script = "${pkgs.zwave-js-ui}/bin/zwave-js-ui";
> +      wantedBy = [ "multi-user.target" ];

Secure options? https://nixos.wiki/wiki/Systemd_Hardening

From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/librechat: init module
Date: Mon, 02 Jun 2025 10:40:18 +0000
Message-ID: <412668.rc2120744619@nixpkgs.nixlore.dev>
In-Reply-To: <412668.patch.d7fa95990fd8@nixpkgs.nixlore.dev>
References: <412668@nixpkgs.nixlore.dev> <412668.patch.d7fa95990fd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412668#discussion_r2120744619
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/librechat.nix b/nixos/modules/services/web-apps/librechat.nix
> @@ -0,0 +1,162 @@
> [...]
> +  config = lib.mkIf cfg.enable {
> +    assertions = [
> +      (lib.mkIf (cfg.env ? PORT) {
> +        assertion = cfg.port == cfg.env.PORT;
> +        message = "You cannot set services.librechat.port and services.librechat.env.PORT to different values.";
> +      })
> +    ];
> +    networking.firewall.allowedTCPPorts = lib.optionals cfg.openFirewall [ cfg.port ];

```suggestion
    networking.firewall.allowedTCPPorts = lib.optional cfg.openFirewall cfg.port;
```

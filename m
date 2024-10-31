From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/taler: init module
Date: Thu, 31 Oct 2024 22:15:22 +0000
Message-ID: <332699.rc1825237832@nixpkgs.nixlore.dev>
In-Reply-To: <332699@nixpkgs.nixlore.dev>
References: <332699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332699#discussion_r1825237832
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/taler/module.nix b/nixos/modules/services/taler/module.nix
> @@ -0,0 +1,108 @@
> [...]
> +              description = ''
> +                The currency which taler services will operate with. This cannot be changed later.
> +              '';
> +            };
> +            CURRENCY_ROUND_UNIT = lib.mkOption {
> +              type = lib.types.str;
> +              default = "${cfg.settings.taler.CURRENCY}:0.01";
> +              defaultText = "0.01 in {option}`CURRENCY`";

```suggestion
              defaultText = lib.literalExpression ''
                "''${config.services.taler.settings.taler.CURRENCY}:0.01"
              '';
```

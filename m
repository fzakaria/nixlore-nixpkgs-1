From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/pairdrop: init module
Date: Sun, 01 Jun 2025 20:30:00 +0000
Message-ID: <378907.rc2119567398@nixpkgs.nixlore.dev>
In-Reply-To: <378907.patch.3017b2746c42@nixpkgs.nixlore.dev>
References: <378907@nixpkgs.nixlore.dev> <378907.patch.3017b2746c42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378907#discussion_r2119567398
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/pairdrop.nix b/nixos/modules/services/web-apps/pairdrop.nix
> @@ -0,0 +1,154 @@
> [...]
> +      let
> +        rtcConfig = cfg.settings.RTC_CONFIG;
> +        primitiveSettings = builtins.removeAttrs cfg.settings [ "RTC_CONFIG" ];
> +        environment =
> +          {
> +            PORT = toString cfg.port;
> +          }
> +          // (mapAttrs (_: v: if isBool v then boolToString v else toString v) primitiveSettings)

```suggestion
          // (mapAttrs lib.toString primitiveSettings)
```

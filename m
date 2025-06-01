From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/pairdrop: init module
Date: Sun, 01 Jun 2025 21:25:10 +0000
Message-ID: <378907.rc2119599723@nixpkgs.nixlore.dev>
In-Reply-To: <378907.rc2119567398@nixpkgs.nixlore.dev>
References: <378907@nixpkgs.nixlore.dev> <378907.rc2119567398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378907#discussion_r2119599723
X-GitHub-Login: diogotcorreia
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

`lib.toString` does not exist :thinking:
```
nix-repl> :l <nixpkgs>
Added 24722 variables.

nix-repl> lib.toString true
error: attribute 'toString' missing
       at «string»:1:1:
            1| lib.toString true
             | ^
       Did you mean isString?

nix-repl> lib.boolToString true
"true"

nix-repl> toString true
"1"
```

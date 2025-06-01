From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/pairdrop: init module
Date: Sun, 01 Jun 2025 20:31:42 +0000
Message-ID: <378907.rc2119567803@nixpkgs.nixlore.dev>
In-Reply-To: <378907.patch.3017b2746c42@nixpkgs.nixlore.dev>
References: <378907@nixpkgs.nixlore.dev> <378907.patch.3017b2746c42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378907#discussion_r2119567803
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/pairdrop.nix b/nixos/modules/services/web-apps/pairdrop.nix
> @@ -0,0 +1,154 @@
> [...]
> +          ]);
> +
> +        options = {
> +          RTC_CONFIG = mkOption {
> +            type = types.oneOf [
> +              json.type
> +              types.path
> +            ];

This can be written more compactly as
```suggestion
            type = types.either json.type types.path;
```

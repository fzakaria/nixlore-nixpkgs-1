From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cfssl: Add Disable Option
Date: Thu, 03 Apr 2025 13:36:26 +0000
Message-ID: <393943.rc2027016723@nixpkgs.nixlore.dev>
In-Reply-To: <393943.patch.4392f03db71e@nixpkgs.nixlore.dev>
References: <393943@nixpkgs.nixlore.dev> <393943.patch.4392f03db71e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393943#discussion_r2027016723
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/cfssl.nix b/nixos/modules/services/security/cfssl.nix
> @@ -164,6 +164,12 @@ in
>        ];
>        description = "Log level (0 = DEBUG, 5 = FATAL).";
>      };
> +
> +    disable = lib.mkOption {
> +      default = null;
> +      type = lib.types.nullOr lib.types.str;
> +      description = "Endpoints to disable (comma-separated list)";

nit: there's `types.commas` a string where multiple definitions are concatenated with a comma in between.

From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mautrix-whatsapp: upgrade default config
Date: Sat, 05 Jul 2025 21:42:00 +0000
Message-ID: <420722.rc2187768053@nixpkgs.nixlore.dev>
In-Reply-To: <420722.patch.65a1a7985a70@nixpkgs.nixlore.dev>
References: <420722@nixpkgs.nixlore.dev> <420722.patch.65a1a7985a70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420722#discussion_r2187768053
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/mautrix-whatsapp.nix b/nixos/modules/services/matrix/mautrix-whatsapp.nix
> @@ -49,74 +70,87 @@ let
> [...]
>      };
>  
>      serviceDependencies = lib.mkOption {
>        type = with lib.types; listOf str;
> -      default = lib.optional config.services.matrix-synapse.enable config.services.matrix-synapse.serviceUnit;
> +      default =
> +        (lib.optional config.services.matrix-synapse.enable config.services.matrix-synapse.serviceUnit)
> +        ++ (lib.optional config.services.matrix-conduit.enable "conduit.service");

```suggestion
        lib.optional config.services.matrix-synapse.enable config.services.matrix-synapse.serviceUnit
        ++ lib.optional config.services.matrix-conduit.enable "conduit.service";
```

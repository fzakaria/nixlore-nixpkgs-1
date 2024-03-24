From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networking: add `networking.machineId`
Date: Sun, 24 Mar 2024 16:30:19 +0000
Message-ID: <286140.rc1536857693@nixpkgs.nixlore.dev>
In-Reply-To: <286140.rc1525544415@nixpkgs.nixlore.dev>
References: <286140@nixpkgs.nixlore.dev> <286140.rc1525544415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286140#discussion_r1536857693
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-interfaces.nix b/nixos/modules/tasks/network-interfaces.nix
> @@ -521,7 +521,10 @@ in
> [...]
>      networking.hostId = mkOption {
> -      default = null;
> +      default = lib.optionalString (config.networking.machineId != null) lib.substring 0 8 config.networking.machineId;
> +      defaultText = literalExpression ''
> +        if config.networking.machineId != null then lib.substring 0 8 config.networking.machineId else null
> +      '';
>        example = "4e98920d";
>        type = types.nullOr types.str;

It should be resolved now, please check if I understood correctly :)

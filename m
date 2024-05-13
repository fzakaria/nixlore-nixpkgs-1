From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/garage: drop replication_mode setting
Date: Mon, 13 May 2024 08:00:27 +0000
Message-ID: <309643.rc1598038785@nixpkgs.nixlore.dev>
In-Reply-To: <309643.patch.aa64bb27bab9@nixpkgs.nixlore.dev>
References: <309643@nixpkgs.nixlore.dev> <309643.patch.aa64bb27bab9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309643#discussion_r1598038785
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/garage.nix b/nixos/modules/services/web-servers/garage.nix
> @@ -71,6 +64,19 @@ in
> [...]
> +      # We removed our module-level default for replication_mode. If a user upgraded
> +      # to garage 1.0.0 while relying on the module-level default, they would be left
> +      # with a config which evaluates and builds, but then garage refuses to start
> +      # because either replication_factor or replication_mode is required.
> +      # This assertion can be removed in NixOS 24.11, when all users have been warned once.
> +      {
> +        assertion = (cfg.settings ? replication_factor || cfg.settings ? replication_mode) || lib.versionOlder cfg.package "1.0.0";
> +        message = "Garage 1.0.0 requires an explicit replication factor to be set.\nPlease set replication_factor to 1 explicitly to preserve the previous behavior.\nhttps://git.deuxfleurs.fr/Deuxfleurs/garage/src/tag/v1.0.0/doc/book/reference-manual/configuration.md#replication_factor";

Use multiline strings
```suggestion
        message = ''
          Garage requires an explicit replication factor to be set since version 1.0.0.
        
          Please set `services.garage.settings.replication_factor` to 1 explicitly to preserve the previous behavior.
          See https://git.deuxfleurs.fr/Deuxfleurs/garage/src/tag/v1.0.0/doc/book/reference-manual/configuration.md#replication_factor for more info.
        '';
```

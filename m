From: "Djabx" <Djabx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/snapper: add snapper opts
Date: Thu, 20 Jun 2024 15:25:46 +0000
Message-ID: <321237.rc1647765430@nixpkgs.nixlore.dev>
In-Reply-To: <321237.rc1647653048@nixpkgs.nixlore.dev>
References: <321237@nixpkgs.nixlore.dev> <321237.rc1647653048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321237#discussion_r1647765430
X-GitHub-Login: Djabx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/snapper.nix b/nixos/modules/services/misc/snapper.nix
> @@ -78,6 +78,54 @@ let
>          Defines whether hourly snapshots should be created.
>        '';
>      };
> +
> +    TIMELINE_LIMIT_HOURLY = mkOption {

For what I understand, options are copied "as is" in the configuration file.

```
        // (mapAttrs'
          (name: subvolume: nameValuePair "snapper/configs/${name}" ({
            text = lib.generators.toKeyValue { inherit mkKeyValue; } (filterAttrs (k: v: v != defaultOf k) subvolume);
          }))
          cfg.configs)
```

End I'm not sur I want to change this magic line.

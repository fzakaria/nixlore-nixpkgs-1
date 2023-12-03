From: "eliandoran" <eliandoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/snmpd: init
Date: Sun, 03 Dec 2023 11:45:43 +0000
Message-ID: <271481.rc1413055994@nixpkgs.nixlore.dev>
In-Reply-To: <271481.rc1412831886@nixpkgs.nixlore.dev>
References: <271481@nixpkgs.nixlore.dev> <271481.rc1412831886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271481#discussion_r1413055994
X-GitHub-Login: eliandoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/snmpd.nix b/nixos/modules/services/monitoring/snmpd.nix
> @@ -0,0 +1,60 @@
> [...]
> +    };
> +
> +    configFile = lib.mkOption {
> +      type = lib.types.path;
> +      description = lib.mdDoc ''
> +        Path to the snmpd.conf file.
> +      '';
> +    };

@SuperSandro2000 ,

I've chosen to have a config file in order to allow for secrets management when needed. The SNMP v2 has weak security and maybe can be put directly in the Nix store, but the v3 has better user-password authentication and we wouldn't want them in the store.

In any case, I've just added support for both `configFile` and `configText`, with the `configFile` being automatically generated as default from `configText`.

Please have a look at [4f7bced](https://github.com/NixOS/nixpkgs/pull/271481/commits/4f7bcedcceb08a37ba87953812ae60bd73b6180b)

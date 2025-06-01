From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pushlog: init at 0.3.1 (pkg+module)
Date: Sun, 01 Jun 2025 09:49:39 +0000
Message-ID: <412677.rc2118951509@nixpkgs.nixlore.dev>
In-Reply-To: <412677.patch.70503b142bd8@nixpkgs.nixlore.dev>
References: <412677@nixpkgs.nixlore.dev> <412677.patch.70503b142bd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412677#discussion_r2118951509
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/logging/pushlog.nix b/nixos/modules/services/logging/pushlog.nix
> @@ -0,0 +1,171 @@
> [...]
> +        format of an EnvironmentFile as described by systemd.exec(5)
> +
> +        PUSHLOG_PUSHOVER_TOKEN, PUSHLOG_PUSHOVER_USER_KEY
> +      '';
> +      default = null;
> +    };
> +
> +    settings = {

If this is supposed to be fed directly into an arbitrary settings file, then it's better to make this into an option with a submodule type, whose freeformType is equal to the type of a YAML document. This way Nix can safely ignore any unrecognized keys while still doing rudimentary type checking against invalid values.

Also, since this option is now able to accept arbitrary keys, it's recommended to only model keys in Nix that are important/significant in some way. You don't have to model every single option. See [Part 2 of RFC 42](https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md) for more details.

```nix
    settings = lib.mkOption {
      type = lib.types.submodule {
        freeformType = format.type;

        options = {
          # ...
        };
      };
    };
```

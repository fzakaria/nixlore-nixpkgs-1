From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] draupnir: init at 2.0.0
Date: Sat, 27 Jan 2024 22:31:04 +0000
Message-ID: <274052.rc1468671606@nixpkgs.nixlore.dev>
In-Reply-To: <274052.r1847301366@nixpkgs.nixlore.dev>
References: <274052@nixpkgs.nixlore.dev> <274052.r1847301366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274052#discussion_r1468671606
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/draupnir.nix b/nixos/modules/services/matrix/draupnir.nix
> @@ -0,0 +1,267 @@
> [...]
> +        A list of rooms to protect (matrix.to URLs).
> +        These can also be configured interactively.
> +      '';
> +    };
> +
> +    settings = mkOption {
> +      default = { };
> +      type = (pkgs.formats.yaml { }).type;

```suggestion
      type = types.submodule {
        freeformType = format.type;
        options = {
           # add important config options with their verbatim name in here; e.g. protectedRooms, managementRoom...
          homeserverUrl = mkOption {
            type = types.str;
            default = "https://matrix.org/";
            description = lib.mdDoc ''
              Base URL of the Matrix homeserver, that provides the Client-Server API.
              If `pantalaimon.enable` is `true`, this option will become the homeserver to which `pantalaimon` connects.
              The listen address of `pantalaimon` will then become the `homeserverUrl` of `draupnir`.
            '';
          };
        };
      };
```

and instantiate the format in the let block, because you'll need it later to generate the config.

```nix
format = pkgs.formats.yaml {};
config = format.generate "draupnir.yaml" cfg.settings;

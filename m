From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ersatztv: init at 25.8.0; nixos/ersatztv init module
Date: Mon, 17 Nov 2025 10:07:26 +0000
Message-ID: <348655.rc2533468345@nixpkgs.nixlore.dev>
In-Reply-To: <348655.patch.5cf1b92c066f@nixpkgs.nixlore.dev>
References: <348655@nixpkgs.nixlore.dev> <348655.patch.5cf1b92c066f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348655#discussion_r2533468345
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/ersatztv.nix b/nixos/modules/services/misc/ersatztv.nix
> @@ -0,0 +1,114 @@
> [...]
> +        type = path;
> +        default = "/var/lib/ersatztv";
> +        description = ''
> +          State directory for ErsatzTV
> +        '';
> +      };
> +
> +      baseUrl = mkOption {

Rather than a `baseUrl` option, I would add an `environment`/`settings` option, with default values for the following:

* [`ETV_UI_PORT`](https://ersatztv.org/docs/networking/#port-numbers): 8409
* `ETV_BASE_URL`: `/`
* ...

```nix
    let
      defaultSettings = {
        ETV_UI_PORT = 8409;
        ETV_BASE_URL = "/";
      };
    in
    // ...
    options.services.ersatztv.settings = lib.mkOption {
    type = lib.types.submodule {
      freeformType = with lib.types; attrsOf (oneOf [ bool float int str ]);
      default = defaultSettings;
      description = "Settings to pass to the document exporter as CLI arguments.";
    };
    // ...
    config.services.ersatztv.settings = lib.mapAttrs (_: lib.mkDefault) defaultSettings;
```

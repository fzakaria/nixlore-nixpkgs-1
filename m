From: "stuebinm" <stuebinm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mollysocket: init at 1.3.0, nixos/mollysocket: init
Date: Sun, 10 Mar 2024 00:21:19 +0000
Message-ID: <278981.rc1518694230@nixpkgs.nixlore.dev>
In-Reply-To: <278981.patch.078994248a1e@nixpkgs.nixlore.dev>
References: <278981@nixpkgs.nixlore.dev> <278981.patch.078994248a1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278981#discussion_r1518694230
X-GitHub-Login: stuebinm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/mollysocket.nix b/nixos/modules/services/misc/mollysocket.nix
> @@ -0,0 +1,113 @@
> [...]
> +with lib;
> +
> +let
> +  cfg = config.services.mollysocket;
> +  configuration = format.generate "mollysocket.conf" cfg.settings;
> +  format = pkgs.formats.toml { };
> +  package = pkgs.writeShellScriptBin "mollysocket" ''
> +    exec ${lib.getExe pkgs.mollysocket} -c ${configurarion} "$@"

small nitpick:
```suggestion
    export MOLLY_CONF=${configuration}
    exec ${lib.getExe pkgs.mollysocket} "$@"
```
would allow users of the cli to still provide their own config file via `-c`, if they ever want to use a different one from the one the module generated.

Currently, giving `-c` to the wrapper would result in `error: the argument '--config <FILE>' cannot be used multiple times`. But if the config file's location is given via environment variable instead, [supplying a different location via `-c` will take precedence](https://github.com/mollyim/mollysocket?tab=readme-ov-file#configuration) & work as expected.

From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/taler: init module
Date: Thu, 31 Oct 2024 22:13:26 +0000
Message-ID: <332699.rc1825236623@nixpkgs.nixlore.dev>
In-Reply-To: <332699@nixpkgs.nixlore.dev>
References: <332699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332699#discussion_r1825236623
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/taler/module.nix b/nixos/modules/services/taler/module.nix
> @@ -0,0 +1,108 @@
> [...]
> +              default = "\${CACHE_DIRECTORY}/";
> +            };
> +            TALER_RUNTIME_DIR = lib.mkOption {
> +              type = lib.types.str;
> +              internal = true;
> +              default = cfg.runtimeDir;
> +            };
> +          };

Maybe these could be set with these default values in `config` instead? It might make the code less awkward. Then people can override them on their own.

```nix
config = lib.mkIf cfg.enable {
  ...
  services.taler.settings.PATHS = {
    TALER_DATA_HOME = lib.mkDefault "\${STATE_DIRECTORY}/";
    TALER_CACHE_HOME = lib.mkDefault "\${CACHE_DIRECTORY}/";
    TALER_RUNTIME_DIR = cfg.runtimeDir;
  };
};
```

From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pinchflat: init at 2025.3.17, nixos/pinchflat: init
Date: Fri, 14 Mar 2025 22:10:18 +0000
Message-ID: <364135.rc1996350999@nixpkgs.nixlore.dev>
In-Reply-To: <364135.patch.3e3b77473259@nixpkgs.nixlore.dev>
References: <364135@nixpkgs.nixlore.dev> <364135.patch.3e3b77473259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364135#discussion_r1996350999
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/pinchflat.nix b/nixos/modules/services/misc/pinchflat.nix
> @@ -0,0 +1,162 @@
> [...]
> +            "TZ_DATA_PATH=${stateDir}/extras/elixir_tz_data"
> +            "LOG_LEVEL=${cfg.logLevel}"
> +            "PHX_SERVER=true"
> +          ]
> +          ++ optional cfg.selfhosted [ "RUN_CONTEXT=selfhosted" ]
> +          ++ attrValues (mapAttrs (name: value: name + "=" + builtins.toString value) cfg.extraConfig);
> +        EnvironmentFile = optional (cfg.secretsFile != null) cfg.secretsFile;
> +        ExecStartPre = "${cfg.package}/bin/migrate";

```suggestion
        ExecStartPre = "${lib.getExe' cfg.package "migrate"}";
```

From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/go-away: init module
Date: Fri, 01 Aug 2025 00:54:01 +0000
Message-ID: <414594.rc2246646772@nixpkgs.nixlore.dev>
In-Reply-To: <414594.patch.48d1e4c31ddb@nixpkgs.nixlore.dev>
References: <414594@nixpkgs.nixlore.dev> <414594.patch.48d1e4c31ddb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414594#discussion_r2246646772
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/go-away.nix b/nixos/modules/services/networking/go-away.nix
> @@ -0,0 +1,257 @@
> [...]
> +              "-cache"
> +              "/var/cache/${instanceName name}"
> +              # TODO Other arguments that don't have a corresponding YAML option: -client-ip-header, -path
> +              # TODO Thing that should be handled as credential JWT_PRIVATE_KEY_SEED
> +            ]
> +            ++ instance.extraFlags
> +          );
> +          ExecReload = "${pkgs.coreutils}/bin/kill -SIGHUP $MAINPID";

```suggestion
          ExecReload = toString [
            (lib.getExe' coreutils "kill")
            "-SIGHUP"
            "$MAINPID"
          ];
```

Constructing commandlines using lists is genereally cleaner. Note that due to the `$MAINPID` environment variable we cannot use `escapeSystemdExecArgs` here, so `toString` is the best choice.

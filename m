From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pgscv: init package + module
Date: Sat, 01 Mar 2025 22:00:06 +0000
Message-ID: <386064.rc1976498079@nixpkgs.nixlore.dev>
In-Reply-To: <386064.patch.80b437dfa720@nixpkgs.nixlore.dev>
References: <386064@nixpkgs.nixlore.dev> <386064.patch.80b437dfa720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386064#discussion_r1976498079
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/pgscv.nix b/nixos/modules/services/monitoring/pgscv.nix
> @@ -0,0 +1,67 @@
> [...]
> +      requires = [ "network-online.target" ];
> +      after = [ "network-online.target" ];
> +      path = [ pkgs.glibc ]; # shells out to getconf
> +
> +      serviceConfig = {
> +        User = "postgres";
> +        Group = "postgres";
> +        ExecStart = "${pkgs.pgscv}/bin/pgscv --log-level=${cfg.logLevel} --config-file=${configFile}";

```suggestion
        ExecStart = utils.escapeSystemdExecArgs ([
          (lib.getExe cfg.package)
          "--log-level=${cfg.logLevel}"
          "--config-file=${configFile}"
        ] ++ cfg.extraArgs);
```

Guarantee proper tokenization and an escape hatch for custom arguments.

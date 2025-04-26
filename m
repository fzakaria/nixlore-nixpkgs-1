From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/lasuite-docs: init
Date: Sat, 26 Apr 2025 01:28:00 +0000
Message-ID: <401798.rc2061097408@nixpkgs.nixlore.dev>
In-Reply-To: <401798.patch.f3120f071074@nixpkgs.nixlore.dev>
References: <401798@nixpkgs.nixlore.dev> <401798.patch.f3120f071074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401798#discussion_r2061097408
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/lasuite-docs.nix b/nixos/modules/services/web-apps/lasuite-docs.nix
> @@ -0,0 +1,473 @@
> [...]
> +
> +        if [ "${cfg.package.version}" != "$(cat .version)" ]; then
> +          ${getExe cfg.package} migrate && echo -n "${cfg.package.version}" > .version
> +        fi
> +      '';
> +
> +      script = ''
> +        ${pythonPreloadSecrets}

I think the secrets should go into `preStart` and the script can be replaced by `ExecStart` and use a structured approach to create the command line, given that users might want to customize the gunicorn commandline.

```
  ExecStart = utils.escapeSystemdExecArgs ([
    (lib.getExe' cfg.package "gunicorn")
    "--config=${gunicornSettingsFile"
    "impress.wsgi:application"
  ] ++ cfg.gunicorn.extraArgs);
```

Maybe appending `extraArgs` after the application module is too late, not sure.

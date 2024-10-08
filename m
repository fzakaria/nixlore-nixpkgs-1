From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.mlflow: 2.14.3 -> 2.16.2
Date: Tue, 08 Oct 2024 08:21:19 +0000
Message-ID: <347104.rc1791423594@nixpkgs.nixlore.dev>
In-Reply-To: <347104.rc1790441677@nixpkgs.nixlore.dev>
References: <347104@nixpkgs.nixlore.dev> <347104.rc1790441677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347104#discussion_r1791423594
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mlflow-server/default.nix b/pkgs/servers/mlflow-server/default.nix
> @@ -1,36 +1,41 @@
> [...]
> +      + ''
> +        substituteInPlace mlflow/utils/process.py --replace \
> +          "child = subprocess.Popen(cmd, env=cmd_env, cwd=cwd, universal_newlines=True," \
> +          "cmd[0]='$out/bin/gunicornMlflow'; child = subprocess.Popen(cmd, env=cmd_env, cwd=cwd, universal_newlines=True,"
>        '';
>  
> +    gunicornScript = writeText "gunicornMlflow" ''
> +      #!/usr/bin/env python

Can you try adding an entrypoint to setup.cfg or pyptoject.toml?
It would be really cool to avoid the python code hete

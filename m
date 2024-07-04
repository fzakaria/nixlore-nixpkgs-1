From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Seafile: 10.0.1 -> 11.0.12
Date: Thu, 04 Jul 2024 07:28:11 +0000
Message-ID: <318727.rc1665259201@nixpkgs.nixlore.dev>
In-Reply-To: <318727.patch.073099d0f7a1@nixpkgs.nixlore.dev>
References: <318727@nixpkgs.nixlore.dev> <318727.patch.073099d0f7a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318727#discussion_r1665259201
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/seafile.nix b/nixos/modules/services/networking/seafile.nix
> @@ -248,15 +364,15 @@ in
> [...]
>              RuntimeDirectory = "seahub";
>              StateDirectory = "seafile";
>              LogsDirectory = "seafile";
>              ConfigurationDirectory = "seafile";
> +            ReadWritePaths = optionalDataDir;
>              ExecStart = ''
> -              ${pkgs.seahub.python.pkgs.gunicorn}/bin/gunicorn seahub.wsgi:application \
> +              ${python.pkgs.gunicorn}/bin/gunicorn seahub.wsgi:application \

```suggestion
              ${lib.getExe python.pkgs.gunicorn} seahub.wsgi:application \
```

From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] WIP: archivebox: 0.7.2 -> 0.8.6rc3; nixos/archivebox: init
Date: Sat, 09 Nov 2024 20:50:52 +0000
Message-ID: <354836.rc1835522452@nixpkgs.nixlore.dev>
In-Reply-To: <354836.patch.2e2f1df613ae@nixpkgs.nixlore.dev>
References: <354836@nixpkgs.nixlore.dev> <354836.patch.2e2f1df613ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354836#discussion_r1835522452
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/manage-django-project/default.nix b/pkgs/development/python-modules/manage-django-project/default.nix
> @@ -0,0 +1,121 @@
> [...]
> +      --replace-fail '.../bin/coverage' '${coverage}/bin/coverage'
> +
> +    substituteInPlace manage_django_project/tests/test_command_install.py \
> +    manage_django_project/tests/test_command_update_req_basic_update_req_1.snapshot.json \
> +      --replace-fail '.../bin/pip' '${pip}/bin/pip'
> +
> +    substituteInPlace manage_django_project/tests/test_command_safety.py \
> +      --replace-fail '.../bin/pip-audit' '${lib.getExe pkgs.pip-audit}'

```suggestion
      --replace-fail '.../bin/pip-audit' '${lib.getExe pip-audit}'
```

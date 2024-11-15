From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] WIP: archivebox: 0.7.2 -> 0.8.6rc3; nixos/archivebox: init
Date: Fri, 15 Nov 2024 11:12:25 +0000
Message-ID: <354836.rc1843608492@nixpkgs.nixlore.dev>
In-Reply-To: <354836.patch.2e2f1df613ae@nixpkgs.nixlore.dev>
References: <354836@nixpkgs.nixlore.dev> <354836.patch.2e2f1df613ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354836#discussion_r1843608492
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/manage-django-project/default.nix b/pkgs/development/python-modules/manage-django-project/default.nix
> @@ -0,0 +1,121 @@
> [...]
> +    hash = "sha256-HkosxxFsX5juqKqwbF+2jTCsiKa1Y+zADFjxdlRBBVk=";
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace manage_django_project/tests/test_command_coverage.py \
> +    manage_django_project/tests/test_command_tox.py \
> +    manage_django_project/tests/test_command_update_test_snapshot_files.py \
> +      --replace-fail '.../bin/coverage' '${coverage}/bin/coverage'

Could be better to patch https://github.com/jedie/manage_django_project/blob/a07806a0304c0106f8378fad69b91de5c52f0b16/manage_django_project/tests/command_test_utils.py#L13 instead to strip the nix store path, so we don't have to patch all the separate tests.

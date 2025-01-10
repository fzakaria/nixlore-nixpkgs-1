From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vorta: cleanup
Date: Fri, 10 Jan 2025 10:41:55 +0000
Message-ID: <372512.rc1910190344@nixpkgs.nixlore.dev>
In-Reply-To: <372512.rc1909948519@nixpkgs.nixlore.dev>
References: <372512@nixpkgs.nixlore.dev> <372512.rc1909948519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372512#discussion_r1910190344
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/backup/vorta/default.nix b/pkgs/applications/backup/vorta/default.nix
> @@ -23,26 +24,30 @@ python3Packages.buildPythonApplication rec {
> [...]
> +    packaging
>      peewee
> -    pyqt6
> +    platformdirs
>      psutil
> +    pyqt6
>      secretstorage
>      setuptools

Removing it from here leads to:
```
* Getting build dependencies for wheel...

Traceback (most recent call last):
  File "/nix/store/a1p5xi82210z0i5avgk8z5caaik78l96-python3.12-pyproject-hooks-1.2.0/lib/python3.12/site-packages/pyproject_hooks/_impl.py", line 402, in _call_hook
    raise BackendUnavailable(
pyproject_hooks._impl.BackendUnavailable: Cannot import 'setuptools.build_meta'

ERROR Backend 'setuptools.build_meta' is not available.
```

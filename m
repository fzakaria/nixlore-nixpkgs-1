From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixos-rebuild-ng:_improve_readability_of_error_?= =?utf-8?q?messages_containing_Pa=E2=80=A6?=
Date: Wed, 30 Apr 2025 08:57:18 +0000
Message-ID: <402997.rc2068205910@nixpkgs.nixlore.dev>
In-Reply-To: <402997.patch.f884275d530d@nixpkgs.nixlore.dev>
References: <402997@nixpkgs.nixlore.dev> <402997.patch.f884275d530d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402997#discussion_r2068205910
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/process.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/process.py
> @@ -127,10 +128,12 @@ def run_wrapper(
>          kwargs,
>          extra_env,
>      )
> +    # This makes error messages more readable by not having Path objects in the error message.
> +    stringified_args = [str(arg) if isinstance(arg, Path) else arg for arg in args]

I don't like this approach since this means we lose information when we want the full stack traces, like when using `--verbose`.

My suggestion is to move this code to a Exception handler like the ones we have in `__init__.main()`. We already have a `CalledProcessError`, I think we can check if the args in the error includes a Path and stringify there if `logger.level != DEBUG`.

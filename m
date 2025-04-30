From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixos-rebuild-ng:_improve_readability_of_error_?= =?utf-8?q?messages_containing_Pa=E2=80=A6?=
Date: Wed, 30 Apr 2025 10:46:48 +0000
Message-ID: <402997.rc2068418304@nixpkgs.nixlore.dev>
In-Reply-To: <402997.rc2068204979@nixpkgs.nixlore.dev>
References: <402997@nixpkgs.nixlore.dev> <402997.rc2068204979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402997#discussion_r2068418304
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

I think my suggestion of just handling the exception in `main()` will avoid the need to change the mocks too.

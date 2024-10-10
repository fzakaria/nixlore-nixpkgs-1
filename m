From: "vlaci" <vlaci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] unblob: init at 25.1.8
Date: Thu, 10 Oct 2024 15:19:39 +0000
Message-ID: <345554.rc1795663950@nixpkgs.nixlore.dev>
In-Reply-To: <345554.rc1795206218@nixpkgs.nixlore.dev>
References: <345554@nixpkgs.nixlore.dev> <345554.rc1795206218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345554#discussion_r1795663950
X-GitHub-Login: vlaci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unblob/tests.nix b/pkgs/by-name/un/unblob/tests.nix
> @@ -0,0 +1,28 @@
> [...]
> +    ]
> +    ++ unblob.runtimeDeps;
> +
> +  pytestFlagsArray = [
> +    "--no-cov"
> +    # `disabledTests` swallows the parameters between square brackets
> +    # https://github.com/tytso/e2fsprogs/issues/152
> +    "-k 'not test_all_handlers[filesystem.extfs]'"

See comment above, I could not use `disabledTests`, as it swallows everything in square brackets. Tried escaping in various ways, but the command line was always messed up:

- `test_all_handlers[filesystem.extfs]` -> `test_all_handlers`
- `test_all_handlers\[filesystem.extfs\]` -> `test_all_handlers`
- `test_all_handlers\\[filesystem.extfs\\]` -> `test_all_handlers\[filesystem.extfs\]`

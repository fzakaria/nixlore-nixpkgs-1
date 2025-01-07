From: "ruro" <ruro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Python fix venv
Date: Tue, 07 Jan 2025 12:08:40 +0000
Message-ID: <358823.rc1905362223@nixpkgs.nixlore.dev>
In-Reply-To: <358823.rc1905311829@nixpkgs.nixlore.dev>
References: <358823@nixpkgs.nixlore.dev> <358823.rc1905311829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358823#discussion_r1905362223
X-GitHub-Login: ruro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/wrap-python.nix b/pkgs/development/interpreters/python/wrap-python.nix
> @@ -35,8 +35,10 @@ makePythonHook {
> [...]
>            import site
>            import functools
> -          sys.argv[0] = '"'$(readlink -f "$f")'"'
> -          functools.reduce(lambda k, p: site.addsitedir(p, k), ['"$([ -n "$program_PYTHONPATH" ] && (echo "'$program_PYTHONPATH'" | sed "s|:|','|g") || true)"'], site._init_pathinfo())
> +          import os
> +          _nix_direct = os.environ.pop("NIX_PYTHON_IN_ENV", None) != "true"
> +          sys.argv[0] = '"'$(readlink -f "$f")'"' if _nix_direct else sys.argv[0]
> +          functools.reduce(lambda k, p: site.addsitedir(p, k), ['"$([ -n "$program_PYTHONPATH" ] && (echo "'$program_PYTHONPATH'" | sed "s|:|','|g") || true)"'], site._init_pathinfo()) if _nix_direct else None

I've thought about it some more, and it seems to me that the primary reason why we can't do this is that it would create a circular reference.

Ideally, instead of doing `site.addsitedir` at runtime, the shebang in `/nix/store/aaaa-python3.12-foo-1.0.0/bin/foo` should just be replaced with `#!/nix/store/bbbb-python3-3.12.8-env/bin/python`. Where `bbbb` is an instance of python that would just "pick up" the correct environment (from `/nix/store/bbbb-python3-3.12.8-env/lib/python3.12/site-packages`).

However, `/nix/store/bbbb-python3-3.12.8-env/lib/python3.12/site-packages` would also need to contain symlinks to `/nix/store/aaaa-python3.12-foo-1.0.0/lib/python3.12/site-packages/libfoo` (because `bin/foo` also needs `libfoo`). But this is not possible since this would create a circular dependency `aaaa (bin/foo) -> bbbb (bin/python) -> bbbb (lib/*/site-packages) -> aaaa (lib/*/site-packages/libfoo)`.

I think that this **could** be solved without creating any circular references if #170577 (or something like it) were to be implemented. Alternatively, the whole environment could be included inside the `aaaa` derivation (something like `/nix/store/aaaa-python3.12-foo-1.0.0/nix-support/env/...`).

Honestly, all of this is kind of yucky :unamused: (less yucky than the current situation, of course).

From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Python fix venv
Date: Mon, 25 Nov 2024 08:01:40 +0000
Message-ID: <358823.rc1856019522@nixpkgs.nixlore.dev>
In-Reply-To: <358823.patch.0541966707a8@nixpkgs.nixlore.dev>
References: <358823@nixpkgs.nixlore.dev> <358823.patch.0541966707a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358823#discussion_r1856019522
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/wrap-python.nix b/pkgs/development/interpreters/python/wrap-python.nix
> @@ -35,8 +35,11 @@ makePythonHook {
> [...]
>            import functools
> -          sys.argv[0] = '"'$(readlink -f "$f")'"'
> -          functools.reduce(lambda k, p: site.addsitedir(p, k), ['"$([ -n "$program_PYTHONPATH" ] && (echo "'$program_PYTHONPATH'" | sed "s|:|','|g") || true)"'], site._init_pathinfo())
> +          import os
> +          _nix_direct = os.getenv("NIX_PYTHON_IN_ENV", None) != "true"
> +          sys.argv[0] = '"'$(readlink -f "$f")'"' if _nix_direct else sys.argv[0]
> +          functools.reduce(lambda k, p: site.addsitedir(p, k), ['"$([ -n "$program_PYTHONPATH" ] && (echo "'$program_PYTHONPATH'" | sed "s|:|','|g") || true)"'], site._init_pathinfo()) if _nix_direct else None
> +          os.environ.pop('NIX_PYTHON_IN_ENV') if not _nix_direct else None

```suggestion
```

From: "ruro" <ruro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Python fix venv
Date: Tue, 07 Jan 2025 16:38:37 +0000
Message-ID: <358823.rc1905758659@nixpkgs.nixlore.dev>
In-Reply-To: <358823.rc1905311829@nixpkgs.nixlore.dev>
References: <358823@nixpkgs.nixlore.dev> <358823.rc1905311829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358823#discussion_r1905758659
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

IIRC, @cwp and some other people were also considering removing the wrapping/unwrapping logic, but it was never actually implemented. My comments above were mainly my way of documenting my thought process for why removing this extra wrapping is more complicated than it might seem at first glance.

 So yeah, this is mostly me talking to myself, but also kind of hoping that somebody with a better understanding of the current `python3Packages` machinery might swing by and sanity check my thoughts.

Removing the preamble-wrap thing should probably be beyond the scope of this PR.

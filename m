From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pystac-client: init at 0.8.3
Date: Wed, 28 Aug 2024 09:02:37 +0000
Message-ID: <337434.c2314751997@nixpkgs.nixlore.dev>
In-Reply-To: <337434@nixpkgs.nixlore.dev>
References: <337434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337434#issuecomment-2314751997
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Advice: pytest-benchmark in nativeCheckInputs
>     ╭─[pkgs/development/python-modules/pystac-client/default.nix:41:5]
>     │
>  40 │ ╭─▶   nativeCheckInputs = [
>  41 │ │       pytest-benchmark
>     │ │       ────────┬───────  
>     │ │               ╰───────── remove this from nativeCheckInputs or pass `--benchmark-disable` to pytestFlagsArray
>     ┆ ┆   
>  47 │ ├─▶   ];
>     │ │          
>     │ ╰────────── part of this list
> ────╯

Removal of `pytest-benchmark` is causing following error:

```
       > Executing pytestCheckPhase
       > ERROR: usage: __main__.py [options] [file_or_dir] [file_or_dir] [...]
       > __main__.py: error: unrecognized arguments: --benchmark-skip
       >   inifile: /build/source/pyproject.toml
       >   rootdir: /build/source
```

`--benchmark-skip` is set in `pyproject.toml`.

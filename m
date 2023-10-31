From: "edef1c" <edef1c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.polars: 0.18.13 -> 0.19.12
Date: Tue, 31 Oct 2023 11:36:35 +0000
Message-ID: <264373.c1787042889@nixpkgs.nixlore.dev>
In-Reply-To: <264373@nixpkgs.nixlore.dev>
References: <264373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264373#issuecomment-1787042889
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The jemalloc issues apply to plain Python too, they're just partially suppressed there.
```
> python3 -c 'import polars'
/nix/store/hncw7v8djk0vm5asy0jcggia0k60dhdv-python3-3.11.5-env/lib/python3.11/site-packages/polars/utils/build_info.py:5: UserWarning: polars binary missing!
  from polars.utils.polars_version import get_polars_version
> python3 -c 'import polars.polars'
/nix/store/hncw7v8djk0vm5asy0jcggia0k60dhdv-python3-3.11.5-env/lib/python3.11/site-packages/polars/utils/build_info.py:5: UserWarning: polars binary missing!
  from polars.utils.polars_version import get_polars_version
Traceback (most recent call last):
  File "<string>", line 1, in <module>
ImportError: /nix/store/gsbfr5ar6bki41qwfz6wbrd59z5p9ciw-jemalloc-5.3.0/lib/libjemalloc.so.2: cannot allocate memory in static TLS block
```
Note that the ImportError is suppressed by `__init__.py`:
```
with contextlib.suppress(ImportError):  # Module not available when building docs
    # ensure the object constructor is known by polars
    # we set this once on import

    # we also set other function pointers needed
    # on the rust side. This function is highly
    # unsafe and should only be called once.
    from polars.polars import __register_startup_deps

    __register_startup_deps()
```

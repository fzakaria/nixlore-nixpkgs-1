From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maturin: 1.7.5 -> 1.7.8
Date: Mon, 09 Dec 2024 02:21:06 +0000
Message-ID: <363097.c2526664008@nixpkgs.nixlore.dev>
In-Reply-To: <363097@nixpkgs.nixlore.dev>
References: <363097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363097#issuecomment-2526664008
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Attempting to run the usual `uv` rebuild resulted the same failure as the previous bumps in #359505
```
Finished maturinBuildHook
buildPhase completed in 10 minutes 6 seconds
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for uv-0.4.30-py3-none-linux_x86_64.whl
  + Exception Group Traceback (most recent call last):
  |   File "/nix/store/gdxd1rn8zgjjw08ijghvpazj18n4sjl6-python-runtime-deps-check-hook.py", line 93, in <module>
  |     metadata = get_metadata(args.wheel)
  |                ^^^^^^^^^^^^^^^^^^^^^^^^
  |   File "/nix/store/gdxd1rn8zgjjw08ijghvpazj18n4sjl6-python-runtime-deps-check-hook.py", line 58, in get_metadata
  |     metadata = Metadata.from_raw(raw)
  |                ^^^^^^^^^^^^^^^^^^^^^^
  |   File "/nix/store/qnfndbdg0k5s7zb47l5q9h7cszi56gpf-python3.12-packaging-24.1/lib/python3.12/site-packages/packaging/metadata.py", line 701, in from_raw
  |     raise ExceptionGroup("invalid metadata", exceptions)
  | ExceptionGroup: invalid metadata (1 sub-exception)
  +-+---------------- 1 ----------------
    | Traceback (most recent call last):
    |   File "/nix/store/qnfndbdg0k5s7zb47l5q9h7cszi56gpf-python3.12-packaging-24.1/lib/python3.12/site-packages/packaging/metadata.py", line 661, in from_raw
    |     metadata_version = ins.metadata_version
    |                        ^^^^^^^^^^^^^^^^^^^^
    |   File "/nix/store/qnfndbdg0k5s7zb47l5q9h7cszi56gpf-python3.12-packaging-24.1/lib/python3.12/site-packages/packaging/metadata.py", line 504, in __get__
    |     value = converter(value)
    |             ^^^^^^^^^^^^^^^^
    |   File "/nix/store/qnfndbdg0k5s7zb47l5q9h7cszi56gpf-python3.12-packaging-24.1/lib/python3.12/site-packages/packaging/metadata.py", line 526, in _process_metadata_version
    |     raise self._invalid_metadata(f"{value!r} is not a valid metadata version")
    | packaging.metadata.InvalidMetadata: '2.4' is not a valid metadata version
    +------------------------------------
 ```
Seems this bug is still around. Or maybe we need to bump `packaging` so it can understand this? It's currently [one minor release out of date](https://github.com/pypa/packaging/releases/tag/24.2), but I don't think something like this was added based on the release notes 🤷

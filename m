From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.devito: 4.8.3 -> 4.8.6
Date: Fri, 19 Apr 2024 14:18:44 +0000
Message-ID: <305047.rc1572451047@nixpkgs.nixlore.dev>
In-Reply-To: <305047.rc1572422977@nixpkgs.nixlore.dev>
References: <305047@nixpkgs.nixlore.dev> <305047.rc1572422977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305047#discussion_r1572451047
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/devito/default.nix b/pkgs/development/python-modules/devito/default.nix
> @@ -26,7 +26,7 @@
>  
>  buildPythonPackage rec {
>    pname = "devito";
> -  version = "4.8.3";
> +  version = "4.8.4";
>    format = "setuptools";

Unfortunately, it fails with the following (even after adding `setuptools` to `nativeBuildInputs`):
```
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for devito-4.8.4-py3-none-any.whl
  + Exception Group Traceback (most recent call last):
  |   File "/nix/store/gdxd1rn8zgjjw08ijghvpazj18n4sjl6-python-runtime-deps-check-hook.py", line 93, in <module>
  |     metadata = get_metadata(args.wheel)
  |                ^^^^^^^^^^^^^^^^^^^^^^^^
  |   File "/nix/store/gdxd1rn8zgjjw08ijghvpazj18n4sjl6-python-runtime-deps-check-hook.py", line 58, in get_metadata
  |     metadata = Metadata.from_raw(raw)
  |                ^^^^^^^^^^^^^^^^^^^^^^
  |   File "/nix/store/vy23p29z57xd9r7lmpdqhdbqv8rkvw7n-python3.11-packaging-24.0/lib/python3.11/site-packages/packaging/metadata.py", line 720, in from_raw
  |     raise ExceptionGroup("invalid metadata", exceptions)
  | ExceptionGroup: invalid metadata (1 sub-exception)
  +-+---------------- 1 ----------------
    | Traceback (most recent call last):
    |   File "/nix/store/vy23p29z57xd9r7lmpdqhdbqv8rkvw7n-python3.11-packaging-24.0/lib/python3.11/site-packages/packaging/metadata.py", line 626, in _process_provides_extra
    |     normalized_names.append(utils.canonicalize_name(name, validate=True))
    |                             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    |   File "/nix/store/vy23p29z57xd9r7lmpdqhdbqv8rkvw7n-python3.11-packaging-24.0/lib/python3.11/site-packages/packaging/utils.py", line 45, in canonicalize_name
    |     raise InvalidName(f"name is invalid: {name!r}")
    | packaging.utils.InvalidName: name is invalid: 'python_version_3.8_'
    | 
    | The above exception was the direct cause of the following exception:
    | 
    | Traceback (most recent call last):
    |   File "/nix/store/vy23p29z57xd9r7lmpdqhdbqv8rkvw7n-python3.11-packaging-24.0/lib/python3.11/site-packages/packaging/metadata.py", line 715, in from_raw
    |     getattr(ins, key)
    |   File "/nix/store/vy23p29z57xd9r7lmpdqhdbqv8rkvw7n-python3.11-packaging-24.0/lib/python3.11/site-packages/packaging/metadata.py", line 523, in __get__
    |     value = converter(value)
    |             ^^^^^^^^^^^^^^^^
    |   File "/nix/store/vy23p29z57xd9r7lmpdqhdbqv8rkvw7n-python3.11-packaging-24.0/lib/python3.11/site-packages/packaging/metadata.py", line 628, in _process_provides_extra
    |     raise self._invalid_metadata(
    | packaging.metadata.InvalidMetadata: 'python_version_3.8_' is invalid for 'provides-extra'
    +------------------------------------
```

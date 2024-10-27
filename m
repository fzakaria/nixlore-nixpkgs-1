From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.grpcio: 1.64.1 -> 1.66.1
Date: Sun, 27 Oct 2024 19:28:09 +0000
Message-ID: <351705.rc1818165887@nixpkgs.nixlore.dev>
In-Reply-To: <351705.patch.241c75ed1c4d@nixpkgs.nixlore.dev>
References: <351705@nixpkgs.nixlore.dev> <351705.patch.241c75ed1c4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351705#discussion_r1818165887
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/grpcio/default.nix b/pkgs/development/python-modules/grpcio/default.nix
> @@ -1,36 +1,49 @@
> [...]
>    };
>  
>    outputs = [
>      "out"
>      "dev"
>    ];
>  
> +  build-dependencies = [

I don't think this is a thing. `build-system` is:
```suggestion
  build-system = [
```
Without this change, I'm not able to build `.#python312Packages.grpcio`, it fails pretty quickly with an error about setuptools missing:
```
$ nix build .#python312Packages.grpcio
error: builder for '/nix/store/7kz6idym77sgv6xmvz7zf7fh2cl0dvmd-python3.12-grpcio-1.66.1.drv' failed with exit code 1;
       last 25 log lines:
       > Running phase: buildPhase
       > Executing pypaBuildPhase
       > Creating a wheel...
       > * Getting build dependencies for wheel...
       >
       > Traceback (most recent call last):
       >   File "/nix/store/mwvam3rmj6k3705z55griqzchlkjdajb-python3.12-pyproject-hooks-1.0.0/lib/python3.12/site-packages/pyproject_hooks/_impl.py", line 321, in _call_hook
       >     raise BackendUnavailable(data.get('traceback', ''))
       > pyproject_hooks._impl.BackendUnavailable: Traceback (most recent call last):
       >   File "/nix/store/mwvam3rmj6k3705z55griqzchlkjdajb-python3.12-pyproject-hooks-1.0.0/lib/python3.12/site-packages/pyproject_hooks/_in_process/_in_process.py", line 77, in _build_backend
       >     obj = import_module(mod_path)
       >           ^^^^^^^^^^^^^^^^^^^^^^^
       >   File "/nix/store/wfbjq35kxs6x83c3ncpfxdyl5gbhdx4h-python3-3.12.6/lib/python3.12/importlib/__init__.py", line 90, in import_module
       >     return _bootstrap._gcd_import(name[level:], package, level)
       >            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >   File "<frozen importlib._bootstrap>", line 1387, in _gcd_import
       >   File "<frozen importlib._bootstrap>", line 1360, in _find_and_load
       >   File "<frozen importlib._bootstrap>", line 1310, in _find_and_load_unlocked
       >   File "<frozen importlib._bootstrap>", line 488, in _call_with_frames_removed
       >   File "<frozen importlib._bootstrap>", line 1387, in _gcd_import
       >   File "<frozen importlib._bootstrap>", line 1360, in _find_and_load
       >   File "<frozen importlib._bootstrap>", line 1324, in _find_and_load_unlocked
       > ModuleNotFoundError: No module named 'setuptools'
       >
       > ERROR Backend 'setuptools.build_meta:__legacy__' is not available.
       For full logs, run 'nix log /nix/store/7kz6idym77sgv6xmvz7zf7fh2cl0dvmd-python3.12-grpcio-1.66.1.drv'.
```

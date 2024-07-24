From: "renesat" <renesat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] datalad-gooey: init at unstable-2024-02-20
Date: Wed, 24 Jul 2024 20:28:10 +0000
Message-ID: <329403.rc1690385722@nixpkgs.nixlore.dev>
In-Reply-To: <329403.rc1688687718@nixpkgs.nixlore.dev>
References: <329403@nixpkgs.nixlore.dev> <329403.rc1688687718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329403#discussion_r1690385722
X-GitHub-Login: renesat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/datalad-next/default.nix b/pkgs/development/python-modules/datalad-next/default.nix
> @@ -0,0 +1,106 @@
> [...]
> +  webdavclient3,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "datalad-next";
> +  version = "1.5.0";
> +  pyproject = true;
> +  disabled = pythonOlder "3.12";

I don't know why, but when I try this changes - they run python3.12-setuptools instead 3.11 😕
With python312Packages all work fine...
```python
  postPatch = ''
    # Remove vendorized versioneer.py
    rm versioneer.py
  '';

  build-system = [
    setuptools
    versioneer
  ];
```
```
> nix --print-build-logs build --verbose .#python311Packages.datalad-next 
...
python3.11-datalad-next> * Getting build dependencies for wheel...
python3.11-datalad-next> Traceback (most recent call last):
python3.11-datalad-next>   File "/nix/store/jlvhdbpb49zvgyskmfsniscvhwm5r27l-python3.11-pyproject-hooks-1.0.0/lib/python3.11/site-packages/pyproject_hooks/_in_process/_in_process.py", line 353, in <module>
python3.11-datalad-next>     main()
python3.11-datalad-next>   File "/nix/store/jlvhdbpb49zvgyskmfsniscvhwm5r27l-python3.11-pyproject-hooks-1.0.0/lib/python3.11/site-packages/pyproject_hooks/_in_process/_in_process.py", line 335, in main
python3.11-datalad-next>     json_out['return_val'] = hook(**hook_input['kwargs'])
python3.11-datalad-next>                              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
python3.11-datalad-next>   File "/nix/store/jlvhdbpb49zvgyskmfsniscvhwm5r27l-python3.11-pyproject-hooks-1.0.0/lib/python3.11/site-packages/pyproject_hooks/_in_process/_in_process.py", line 118, in get_requires_for_build_wheel
python3.11-datalad-next>     return hook(config_settings)
python3.11-datalad-next>            ^^^^^^^^^^^^^^^^^^^^^
python3.11-datalad-next>   File "/nix/store/x03rhgdr578lszbh5kgxrngv9xm77gxb-python3.12-setuptools-70.0.0/lib/python3.12/site-packages/setuptools/build_meta.py", line 325, in get_requires_for_build_wheel
python3.11-datalad-next>     return self._get_build_requires(config_settings, requirements=['wheel'])
python3.11-datalad-next>            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
python3.11-datalad-next>   File "/nix/store/x03rhgdr578lszbh5kgxrngv9xm77gxb-python3.12-setuptools-70.0.0/lib/python3.12/site-packages/setuptools/build_meta.py", line 295, in _get_build_requires
python3.11-datalad-next>     self.run_setup()
python3.11-datalad-next>   File "/nix/store/x03rhgdr578lszbh5kgxrngv9xm77gxb-python3.12-setuptools-70.0.0/lib/python3.12/site-packages/setuptools/build_meta.py", line 487, in run_setup
python3.11-datalad-next>     super().run_setup(setup_script=setup_script)
python3.11-datalad-next>   File "/nix/store/x03rhgdr578lszbh5kgxrngv9xm77gxb-python3.12-setuptools-70.0.0/lib/python3.12/site-packages/setuptools/build_meta.py", line 311, in run_setup
python3.11-datalad-next>     exec(code, locals())
python3.11-datalad-next>   File "<string>", line 5, in <module>
python3.11-datalad-next> ModuleNotFoundError: No module named 'versioneer'
```

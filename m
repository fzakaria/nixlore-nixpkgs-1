From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.pomegranate: 0.14.8 -> 1.1.0
Date: Wed, 12 Feb 2025 23:54:51 +0000
Message-ID: <381588.c2655109246@nixpkgs.nixlore.dev>
In-Reply-To: <381588@nixpkgs.nixlore.dev>
References: <381588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381588#issuecomment-2655109246
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Since `cnvkit` is the only consumer of `pomegranate` and it would be crippled by this update, I think we should postpone it until `cnvkit` catches up?

Idk, `pomegranate` is currently failing on `master`:
```
Traceback (most recent call last):
  File "/nix/store/3gviqk9ifhvv8mq5g0r20xb4m6qvv35d-python3.12-pyproject-hooks-1.2.0/lib/python3.12/site-packages/pyproject_hooks/_in_process/_in_process.py", line 389, in <module>
    main()
  File "/nix/store/3gviqk9ifhvv8mq5g0r20xb4m6qvv35d-python3.12-pyproject-hooks-1.2.0/lib/python3.12/site-packages/pyproject_hooks/_in_process/_in_process.py", line 373, in main
    json_out["return_val"] = hook(**hook_input["kwargs"])
                             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/3gviqk9ifhvv8mq5g0r20xb4m6qvv35d-python3.12-pyproject-hooks-1.2.0/lib/python3.12/site-packages/pyproject_hooks/_in_process/_in_process.py", line 143, in get_requi>
    return hook(config_settings)
           ^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/awqs4f1vqa4z83rvngh58hncqhvafymm-python3.12-setuptools-75.8.0/lib/python3.12/site-packages/setuptools/build_meta.py", line 334, in get_requires_for_build_wheel
    return self._get_build_requires(config_settings, requirements=[])
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/awqs4f1vqa4z83rvngh58hncqhvafymm-python3.12-setuptools-75.8.0/lib/python3.12/site-packages/setuptools/build_meta.py", line 304, in _get_build_requires
    self.run_setup()
  File "/nix/store/awqs4f1vqa4z83rvngh58hncqhvafymm-python3.12-setuptools-75.8.0/lib/python3.12/site-packages/setuptools/build_meta.py", line 522, in run_setup
    super().run_setup(setup_script=setup_script)
  File "/nix/store/awqs4f1vqa4z83rvngh58hncqhvafymm-python3.12-setuptools-75.8.0/lib/python3.12/site-packages/setuptools/build_meta.py", line 320, in run_setup
    exec(code, locals())
  File "<string>", line 61, in <module>
  File "/nix/store/4jc4n5hcq7i72phz2faw0sa17apynpf6-python3.12-cython-3.0.11-1/lib/python3.12/site-packages/Cython/Build/Dependencies.py", line 1154, in cythonize
    cythonize_one(*args)
  File "/nix/store/4jc4n5hcq7i72phz2faw0sa17apynpf6-python3.12-cython-3.0.11-1/lib/python3.12/site-packages/Cython/Build/Dependencies.py", line 1321, in cythonize_one
    raise CompileError(None, pyx_file)
Cython.Compiler.Errors.CompileError: pomegranate/utils.pyx
```
Updating it was the most straightforward way to fix it.
Also, the incompatibility of `cvnkit` with this version of `pomegranate` only causes two test failures. It doesn't seem to bad.

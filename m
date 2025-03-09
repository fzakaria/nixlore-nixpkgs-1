From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] uv-sort: init at 0.5.0
Date: Sun, 09 Mar 2025 13:29:55 +0000
Message-ID: <388382.c2708857805@nixpkgs.nixlore.dev>
In-Reply-To: <388382@nixpkgs.nixlore.dev>
References: <388382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388382#issuecomment-2708857805
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GaetanLepage this is the first package that makes use of `uv-dynamic-versioning` as part of the build process, so I assume this issue has remained undetected so far.

I tried to build this package using GitHub as a source, but it seems that `uv-dynamic-versioning` is not compatible with `hatchling`, due to not specifying its own version explicitly?

Here is the traceback
```python
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Traceback (most recent call last):
  File "/nix/store/gxp46ny33gykgxsbkyas7b4d64rd27sy-python3.12-pyproject-hooks-1.2.0/lib/python3.12/site-packages/pyproject_hooks/_in_process/_in_process.py", line 389, in <module>
    main()
  File "/nix/store/gxp46ny33gykgxsbkyas7b4d64rd27sy-python3.12-pyproject-hooks-1.2.0/lib/python3.12/site-packages/pyproject_hooks/_in_process/_in_process.py", line 373, in main
    json_out["return_val"] = hook(**hook_input["kwargs"])
                             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/gxp46ny33gykgxsbkyas7b4d64rd27sy-python3.12-pyproject-hooks-1.2.0/lib/python3.12/site-packages/pyproject_hooks/_in_process/_in_process.py", line 280, in build_wheel
    return _build_backend().build_wheel(
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/pcl9w887942hvk75rwgrbz5vnyqvvwqp-python3.12-hatchling-1.27.0/lib/python3.12/site-packages/hatchling/build.py", line 58, in build_wheel
    return os.path.basename(next(builder.build(directory=wheel_directory, versions=['standard'])))
                            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/pcl9w887942hvk75rwgrbz5vnyqvvwqp-python3.12-hatchling-1.27.0/lib/python3.12/site-packages/hatchling/builders/plugin/interface.py", line 90, in build
    self.metadata.validate_fields()
  File "/nix/store/pcl9w887942hvk75rwgrbz5vnyqvvwqp-python3.12-hatchling-1.27.0/lib/python3.12/site-packages/hatchling/metadata/core.py", line 265, in validate_fields
    _ = self.version
        ^^^^^^^^^^^^
  File "/nix/store/pcl9w887942hvk75rwgrbz5vnyqvvwqp-python3.12-hatchling-1.27.0/lib/python3.12/site-packages/hatchling/metadata/core.py", line 149, in version
    self._version = self._get_version()
                    ^^^^^^^^^^^^^^^^^^^
  File "/nix/store/pcl9w887942hvk75rwgrbz5vnyqvvwqp-python3.12-hatchling-1.27.0/lib/python3.12/site-packages/hatchling/metadata/core.py", line 248, in _get_version
    version = self.hatch.version.cached
              ^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/pcl9w887942hvk75rwgrbz5vnyqvvwqp-python3.12-hatchling-1.27.0/lib/python3.12/site-packages/hatchling/metadata/core.py", line 1456, in cached
    raise type(e)(message) from None
RuntimeError: Error getting the version from source `uv-dynamic-versioning`: Unable to detect version control system. Checked: Git. Not installed: Mercurial, Darcs, Subversion, Bazaar, Fossil, Pijul.

ERROR Backend subprocess exited when trying to invoke build_wheel
error: builder for '/nix/store/wzhchk8rk8fkgb22h7wvyykbdw80dacn-uv-sort-0.5.0.drv' failed with exit code 1;
       last 25 log lines:
       >   File "/nix/store/gxp46ny33gykgxsbkyas7b4d64rd27sy-python3.12-pyproject-hooks-1.2.0/lib/python3.12/site-packages/pyproject_hooks/_in_process/_in_process.py", line 373, in main
       >     json_out["return_val"] = hook(**hook_input["kwargs"])
       >                              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >   File "/nix/store/gxp46ny33gykgxsbkyas7b4d64rd27sy-python3.12-pyproject-hooks-1.2.0/lib/python3.12/site-packages/pyproject_hooks/_in_process/_in_process.py", line 280, in build_wheel
       >     return _build_backend().build_wheel(
       >            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >   File "/nix/store/pcl9w887942hvk75rwgrbz5vnyqvvwqp-python3.12-hatchling-1.27.0/lib/python3.12/site-packages/hatchling/build.py", line 58, in build_wheel
       >     return os.path.basename(next(builder.build(directory=wheel_directory, versions=['standard'])))
       >                             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >   File "/nix/store/pcl9w887942hvk75rwgrbz5vnyqvvwqp-python3.12-hatchling-1.27.0/lib/python3.12/site-packages/hatchling/builders/plugin/interface.py", line 90, in build
       >     self.metadata.validate_fields()
       >   File "/nix/store/pcl9w887942hvk75rwgrbz5vnyqvvwqp-python3.12-hatchling-1.27.0/lib/python3.12/site-packages/hatchling/metadata/core.py", line 265, in validate_fields
       >     _ = self.version
       >         ^^^^^^^^^^^^
       >   File "/nix/store/pcl9w887942hvk75rwgrbz5vnyqvvwqp-python3.12-hatchling-1.27.0/lib/python3.12/site-packages/hatchling/metadata/core.py", line 149, in version
       >     self._version = self._get_version()
       >                     ^^^^^^^^^^^^^^^^^^^
       >   File "/nix/store/pcl9w887942hvk75rwgrbz5vnyqvvwqp-python3.12-hatchling-1.27.0/lib/python3.12/site-packages/hatchling/metadata/core.py", line 248, in _get_version
       >     version = self.hatch.version.cached
       >               ^^^^^^^^^^^^^^^^^^^^^^^^^
       >   File "/nix/store/pcl9w887942hvk75rwgrbz5vnyqvvwqp-python3.12-hatchling-1.27.0/lib/python3.12/site-packages/hatchling/metadata/core.py", line 1456, in cached
       >     raise type(e)(message) from None
       > RuntimeError: Error getting the version from source `uv-dynamic-versioning`: Unable to detect version control system. Checked: Git. Not installed: Mercurial, Darcs, Subversion, Bazaar, Fossil, Pijul.
       >
       > ERROR Backend subprocess exited when trying to invoke build_wheel
       For full logs, run 'nix log /nix/store/wzhchk8rk8fkgb22h7wvyykbdw80dacn-uv-sort-0.5.0.drv'.
```
[Perhaps this is what you are looking for?](https://github.com/ninoseki/uv-dynamic-versioning/commit/7ab284f07fc666d9cff6003fece45b503493c55c)

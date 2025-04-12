From: "implr" <implr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python313Packages.home-assistant-chip-wheels cross: Could not run pkg-config
Date: Sat, 12 Apr 2025 00:55:13 +0000
Message-ID: <397769.c2798344648@nixpkgs.nixlore.dev>
In-Reply-To: <397769@nixpkgs.nixlore.dev>
References: <397769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/397769#issuecomment-2798344648
X-GitHub-Login: implr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried adding this line at the end of postPatch:
```
sed -i 's/pkg_config = ""/pkg_config = "${stdenv.cc.targetPrefix}pkg-config"/' build/config/linux/pkg_config.gni
```
to patch [this default](https://github.com/project-chip/connectedhomeip/blob/6861d865392807721f222f59658d34a5027548bc/build/config/linux/pkg_config.gni#L64C18-L65C1) and it built further, but then failed with:
```
FAILED: python/gen/matter_build_venv/compiled_requirements.txt 
python3 ../../third_party/pigweed/repo/pw_build/py/pw_build/python_runner.py --gn-root ../../ --current-path ../.. --default-toolchain=//build/toolchain/custom:custom --current-toolchain=//third_party/pigweed/repo/pw_build/python_toolchain:python --capture-output --module piptools --python-virtualenv-config python/gen/matter_build_venv/venv_metadata.json --python-dep-list-files python/gen/matter_build_venv._compile_requirements_metadata_path_list.txt -- compile --resolver=backtracking --allow-unsafe --output-file python/gen/matter_build_venv/compiled_requirements.txt python/gen/matter_build_venv/generated_requirements.txt ../../scripts/setup/requirements.build.txt
  ERROR: Could not find a version that satisfies the requirement aiohttp (from versions: none)
Traceback (most recent call last):
  File "/nix/store/xahrr37dmdvbbsp76xasg758xmmwsdhv-python3.13-pip-25.0.1/lib/python3.13/site-packages/pip/_vendor/resolvelib/resolvers.py", line 397, in resolve
    self._add_to_criteria(self.state.criteria, r, parent=None)
    ~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/xahrr37dmdvbbsp76xasg758xmmwsdhv-python3.13-pip-25.0.1/lib/python3.13/site-packages/pip/_vendor/resolvelib/resolvers.py", line 174, in _add_to_criteria
    raise RequirementsConflicted(criterion)
pip._vendor.resolvelib.resolvers.RequirementsConflicted: Requirements conflict: SpecifierRequirement('aiohttp')

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/nix/store/xahrr37dmdvbbsp76xasg758xmmwsdhv-python3.13-pip-25.0.1/lib/python3.13/site-packages/pip/_internal/resolution/resolvelib/resolver.py", line 95, in resolve
    result = self._result = resolver.resolve(
                            ~~~~~~~~~~~~~~~~^
        collected.requirements, max_rounds=limit_how_complex_resolution_can_be
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    )
    ^
  File "/nix/store/xahrr37dmdvbbsp76xasg758xmmwsdhv-python3.13-pip-25.0.1/lib/python3.13/site-packages/pip/_vendor/resolvelib/resolvers.py", line 546, in resolve
    state = resolution.resolve(requirements, max_rounds=max_rounds)
  File "/nix/store/xahrr37dmdvbbsp76xasg758xmmwsdhv-python3.13-pip-25.0.1/lib/python3.13/site-packages/pip/_vendor/resolvelib/resolvers.py", line 399, in resolve
    raise ResolutionImpossible(e.criterion.information)
pip._vendor.resolvelib.resolvers.ResolutionImpossible: [RequirementInformation(requirement=SpecifierRequirement('aiohttp'), parent=None)]

The above exception was the direct cause of the following exception:

Traceback (most recent call last):
  File "<frozen runpy>", line 198, in _run_module_as_main
  File "<frozen runpy>", line 88, in _run_code
  File "/nix/store/9fp2n5ayzq342z7yp68rs7dvx2b21m4l-python3.13-pip-tools-7.4.1/lib/python3.13/site-packages/piptools/__main__.py", line 19, in <module>
    cli()
    ~~~^^
  File "/nix/store/48xwyxd140g53lzrbf59rjhzmcbp9k39-python3.13-click-8.1.8/lib/python3.13/site-packages/click/core.py", line 1161, in __call__
    return self.main(*args, **kwargs)
           ~~~~~~~~~^^^^^^^^^^^^^^^^^
  File "/nix/store/48xwyxd140g53lzrbf59rjhzmcbp9k39-python3.13-click-8.1.8/lib/python3.13/site-packages/click/core.py", line 1082, in main
    rv = self.invoke(ctx)
  File "/nix/store/48xwyxd140g53lzrbf59rjhzmcbp9k39-python3.13-click-8.1.8/lib/python3.13/site-packages/click/core.py", line 1697, in invoke
    return _process_result(sub_ctx.command.invoke(sub_ctx))
                           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^
  File "/nix/store/48xwyxd140g53lzrbf59rjhzmcbp9k39-python3.13-click-8.1.8/lib/python3.13/site-packages/click/core.py", line 1443, in invoke
    return ctx.invoke(self.callback, **ctx.params)
           ~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/48xwyxd140g53lzrbf59rjhzmcbp9k39-python3.13-click-8.1.8/lib/python3.13/site-packages/click/core.py", line 788, in invoke
    return __callback(*args, **kwargs)
  File "/nix/store/48xwyxd140g53lzrbf59rjhzmcbp9k39-python3.13-click-8.1.8/lib/python3.13/site-packages/click/decorators.py", line 33, in new_func
    return f(get_current_context(), *args, **kwargs)
  File "/nix/store/9fp2n5ayzq342z7yp68rs7dvx2b21m4l-python3.13-pip-tools-7.4.1/lib/python3.13/site-packages/piptools/scripts/compile.py", line 470, in cli
    results = resolver.resolve(max_rounds=max_rounds)
  File "/nix/store/9fp2n5ayzq342z7yp68rs7dvx2b21m4l-python3.13-pip-tools-7.4.1/lib/python3.13/site-packages/piptools/resolver.py", line 604, in resolve
    is_resolved = self._do_resolve(
        resolver=resolver,
        compatible_existing_constraints=compatible_existing_constraints,
    )
  File "/nix/store/9fp2n5ayzq342z7yp68rs7dvx2b21m4l-python3.13-pip-tools-7.4.1/lib/python3.13/site-packages/piptools/resolver.py", line 636, in _do_resolve
    resolver.resolve(
    ~~~~~~~~~~~~~~~~^
        root_reqs=self.constraints
        ^^^^^^^^^^^^^^^^^^^^^^^^^^
        + list(compatible_existing_constraints.values()),
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
        check_supported_wheels=not self.options.target_dir,
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    )
    ^
  File "/nix/store/xahrr37dmdvbbsp76xasg758xmmwsdhv-python3.13-pip-25.0.1/lib/python3.13/site-packages/pip/_internal/resolution/resolvelib/resolver.py", line 104, in resolve
    raise error from e
pip._internal.exceptions.DistributionNotFound: No matching distribution found for aiohttp
```
I'm not very confident if it's the right place to patch though, that build system is quite complicated.

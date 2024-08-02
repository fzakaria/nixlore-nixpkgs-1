From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Make `python312Packages.pip-tools` functional also outside of a python development environment?
Date: Fri, 02 Aug 2024 08:00:29 +0000
Message-ID: <331708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331708
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

So today I wanted to try something with `python312Packages.pip-tools` - without adding it to my flake development environment - just run a `pip-compile` command and that's it. Then I noticed that it is not functional as a standalone package, but only when the environment's `python` includes the `pip` tool which is not included by default in Nixpkgs' Python environments.

### Steps to reproduce
```sh
nix shell nixpkgs#python312Packages.pip-tools --command pip-compile
```
Fails with:
```
Traceback (most recent call last):
  File "/nix/store/hxsgpgig41wn3cmkmh0hmxfligp9f6cg-python3.12-pip-tools-7.4.1/bin/.pip-compile-wrapped", line 9, in <module>
    sys.exit(cli())
             ^^^^^
  File "/nix/store/km5k1j2wffwn6wbyxnibd0w0yl2rcabw-python3.12-click-8.1.7/lib/python3.12/site-packages/click/core.py", line 1157, in __call__
    return self.main(*args, **kwargs)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/km5k1j2wffwn6wbyxnibd0w0yl2rcabw-python3.12-click-8.1.7/lib/python3.12/site-packages/click/core.py", line 1078, in main
    rv = self.invoke(ctx)
         ^^^^^^^^^^^^^^^^
  File "/nix/store/km5k1j2wffwn6wbyxnibd0w0yl2rcabw-python3.12-click-8.1.7/lib/python3.12/site-packages/click/core.py", line 1434, in invoke
    return ctx.invoke(self.callback, **ctx.params)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/km5k1j2wffwn6wbyxnibd0w0yl2rcabw-python3.12-click-8.1.7/lib/python3.12/site-packages/click/core.py", line 783, in invoke
    return __callback(*args, **kwargs)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/km5k1j2wffwn6wbyxnibd0w0yl2rcabw-python3.12-click-8.1.7/lib/python3.12/site-packages/click/decorators.py", line 33, in new_func
    return f(get_current_context(), *args, **kwargs)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/hxsgpgig41wn3cmkmh0hmxfligp9f6cg-python3.12-pip-tools-7.4.1/lib/python3.12/site-packages/piptools/scripts/compile.py", line 365, in cli
    metadata = build_project_metadata(
               ^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/hxsgpgig41wn3cmkmh0hmxfligp9f6cg-python3.12-pip-tools-7.4.1/lib/python3.12/site-packages/piptools/build.py", line 68, in build_project_metadata
    with _create_project_builder(src_dir, isolated=isolated, quiet=quiet) as builder:
  File "/nix/store/z7xxy35k7620hs6fn6la5fg2lgklv72l-python3-3.12.4/lib/python3.12/contextlib.py", line 137, in __enter__
    return next(self.gen)
           ^^^^^^^^^^^^^^
  File "/nix/store/hxsgpgig41wn3cmkmh0hmxfligp9f6cg-python3.12-pip-tools-7.4.1/lib/python3.12/site-packages/piptools/build.py", line 104, in _create_project_builder
    env.install(builder.build_system_requires)
  File "/nix/store/8ra1diy7mbnpq2zvn4ppp38ngmkbpd85-python3.12-build-1.2.1/lib/python3.12/site-packages/build/env.py", line 136, in install
    self._env_backend.install_requirements(requirements)
  File "/nix/store/8ra1diy7mbnpq2zvn4ppp38ngmkbpd85-python3.12-build-1.2.1/lib/python3.12/site-packages/build/env.py", line 265, in install_requirements
    run_subprocess(cmd)
  File "/nix/store/8ra1diy7mbnpq2zvn4ppp38ngmkbpd85-python3.12-build-1.2.1/lib/python3.12/site-packages/build/_ctx.py", line 71, in run_subprocess
    subprocess.run(cmd, capture_output=True, check=True, env=env)
  File "/nix/store/z7xxy35k7620hs6fn6la5fg2lgklv72l-python3-3.12.4/lib/python3.12/subprocess.py", line 571, in run
    raise CalledProcessError(retcode, process.args,
subprocess.CalledProcessError: Command '['/nix/store/z7xxy35k7620hs6fn6la5fg2lgklv72l-python3-3.12.4/bin/python3.12', '-m', 'pip', '--python', '/tmp/build-env-6k1whgdi/bin/python', 'install', '--use-pep517', '--no-warn-script-location', '--no-compile', '-r', '/tmp/build-reqs-zm_l6f61.txt']' returned non-zero exit status 1.
```
Because the above `python` doesn't include the `-m` module `pip`. OTH:
```sh
nix shell \
  --impure \
  --expr '
    (builtins.getFlake "nixpkgs").legacyPackages.${builtins.currentSystem}.python3.withPackages(
      ps: [ ps.pip-tools ]
    )
  ' --command python -m piptools compile
```
Works, but it is not trivial to construct this command, and to interpret the error above and to figure out this is the natural workaround.

## Proposed solution

Perhaps we should add a top-level `pip-tools` attribute that will be a `python.withPackages` environment that includes `pip-tools`, and it will launch a `python -m piptools` and the rest of the arguments will be passed to this command? I want to hear your thoughts before implementing this:

Maintainer: @zimbatm (author of https://github.com/NixOS/nixpkgs/pull/184326 : @SCOTT-HAMILTON )

---
GitHub: https://github.com/NixOS/nixpkgs/issues/331708

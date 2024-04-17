From: "jackwilsdon" <jackwilsdon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: apprise when cross-compiling x86_64 -> aarch64
Date: Wed, 17 Apr 2024 17:04:29 +0000
Message-ID: <304841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304841
X-GitHub-Login: jackwilsdon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. Cross-compile `apprise` to aarch64 on an x86_64 machine with the following command:
   ```shell
   $ nix-build \
     -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/master.tar.gz \
     -E 'with import <nixpkgs> { crossSystem.config = "aarch64-unknown-linux-gnu"; }; python3.withPackages (packages: [ packages.apprise ])'
   ```
2. Note the build failure. The underlying error appears to be:
   ```
   /nix/store/gd3shnza1i50zn8zs04fa729ribr88m9-python3-3.11.8/bin/python3.11: No module named pip
   ```
### Build log

Log
```
Sourcing python-remove-tests-dir-hook
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing setuptools-build-hook
Using setuptoolsBuildPhase
Using setuptoolsShellHook
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
@nix { "action": "setPhase", "phase": "unpackPhase" }
Running phase: unpackPhase
unpacking source archive /nix/store/880a5x8hszpl5m40gcsxg5pvp9qshja2-apprise-1.7.6.tar.gz
source root is apprise-1.7.6
setting SOURCE_DATE_EPOCH to timestamp 1713053539 of file apprise-1.7.6/setup.cfg
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: configurePhase
no configure script, doing nothing
@nix { "action": "setPhase", "phase": "buildPhase" }
Running phase: buildPhase
Executing setuptoolsBuildPhase
/nix/store/hfqiwpsw61l3vpvmafa0lqzz8gi2x44q-python3.11-setuptools-69.1.1-aarch64-unknown-linux-gnu/lib/python3.11/site-packages/setuptools/__init__.py:80: _DeprecatedInstaller: setuptools.installer and fetch_build_eggs are deprecated.
!!

        ********************************************************************************
        Requirements should be satisfied by a PEP 517 installer.
        If you are using pip, you can try `pip install --use-pep517`.
        ********************************************************************************

!!
  dist.fetch_build_eggs(dist.setup_requires)
/nix/store/gd3shnza1i50zn8zs04fa729ribr88m9-python3-3.11.8/bin/python3.11: No module named pip
Traceback (most recent call last):
  File "/nix/store/hfqiwpsw61l3vpvmafa0lqzz8gi2x44q-python3.11-setuptools-69.1.1-aarch64-unknown-linux-gnu/lib/python3.11/site-packages/setuptools/installer.py", line 101, in _fetch_build_egg_no_warn
    subprocess.check_call(cmd)
  File "/nix/store/gd3shnza1i50zn8zs04fa729ribr88m9-python3-3.11.8/lib/python3.11/subprocess.py", line 413, in check_call
    raise CalledProcessError(retcode, cmd)
subprocess.CalledProcessError: Command '['/nix/store/gd3shnza1i50zn8zs04fa729ribr88m9-python3-3.11.8/bin/python3.11', '-m', 'pip', '--disable-pip-version-check', 'wheel', '--no-deps', '-w', '/build/tmp350z_faa', '--quiet', 'babel']' returned non-zero exit status 1.

The above exception was the direct cause of the following exception:

Traceback (most recent call last):
  File "/build/apprise-1.7.6/nix_run_setup", line 8, in <module>
    exec(compile(getattr(tokenize, 'open', open)(__file__).read().replace('\\r\\n', '\\n'), __file__, 'exec'))
  File "setup.py", line 63, in <module>
    setup(
  File "/nix/store/hfqiwpsw61l3vpvmafa0lqzz8gi2x44q-python3.11-setuptools-69.1.1-aarch64-unknown-linux-gnu/lib/python3.11/site-packages/setuptools/__init__.py", line 102, in setup
    _install_setup_requires(attrs)
  File "/nix/store/hfqiwpsw61l3vpvmafa0lqzz8gi2x44q-python3.11-setuptools-69.1.1-aarch64-unknown-linux-gnu/lib/python3.11/site-packages/setuptools/__init__.py", line 75, in _install_setup_requires
    _fetch_build_eggs(dist)
  File "/nix/store/hfqiwpsw61l3vpvmafa0lqzz8gi2x44q-python3.11-setuptools-69.1.1-aarch64-unknown-linux-gnu/lib/python3.11/site-packages/setuptools/__init__.py", line 80, in _fetch_build_eggs
    dist.fetch_build_eggs(dist.setup_requires)
  File "/nix/store/hfqiwpsw61l3vpvmafa0lqzz8gi2x44q-python3.11-setuptools-69.1.1-aarch64-unknown-linux-gnu/lib/python3.11/site-packages/setuptools/dist.py", line 636, in fetch_build_eggs
    return _fetch_build_eggs(self, requires)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/hfqiwpsw61l3vpvmafa0lqzz8gi2x44q-python3.11-setuptools-69.1.1-aarch64-unknown-linux-gnu/lib/python3.11/site-packages/setuptools/installer.py", line 38, in _fetch_build_eggs
    resolved_dists = pkg_resources.working_set.resolve(
                     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/hfqiwpsw61l3vpvmafa0lqzz8gi2x44q-python3.11-setuptools-69.1.1-aarch64-unknown-linux-gnu/lib/python3.11/site-packages/pkg_resources/__init__.py", line 813, in resolve
    dist = self._resolve_dist(
           ^^^^^^^^^^^^^^^^^^^
  File "/nix/store/hfqiwpsw61l3vpvmafa0lqzz8gi2x44q-python3.11-setuptools-69.1.1-aarch64-unknown-linux-gnu/lib/python3.11/site-packages/pkg_resources/__init__.py", line 849, in _resolve_dist
    dist = best[req.key] = env.best_match(
                           ^^^^^^^^^^^^^^^
  File "/nix/store/hfqiwpsw61l3vpvmafa0lqzz8gi2x44q-python3.11-setuptools-69.1.1-aarch64-unknown-linux-gnu/lib/python3.11/site-packages/pkg_resources/__init__.py", line 1119, in best_match
    return self.obtain(req, installer)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/hfqiwpsw61l3vpvmafa0lqzz8gi2x44q-python3.11-setuptools-69.1.1-aarch64-unknown-linux-gnu/lib/python3.11/site-packages/pkg_resources/__init__.py", line 1130, in obtain
    return installer(requirement) if installer else None
           ^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/hfqiwpsw61l3vpvmafa0lqzz8gi2x44q-python3.11-setuptools-69.1.1-aarch64-unknown-linux-gnu/lib/python3.11/site-packages/setuptools/installer.py", line 103, in _fetch_build_egg_no_warn
    raise DistutilsError(str(e)) from e
distutils.errors.DistutilsError: Command '['/nix/store/gd3shnza1i50zn8zs04fa729ribr88m9-python3-3.11.8/bin/python3.11', '-m', 'pip', '--disable-pip-version-check', 'wheel', '--no-deps', '-w', '/build/tmp350z_faa', '--quiet', 'babel']' returned non-zero exit status 1.
/nix/store/rn7lsr9nv8d15pwk5fq463bpq845siq4-stdenv-linux/setup: line 1578: pop_var_context: head of shell_variables not a function context   
```
### Additional context

This doesn't happen when compiling for the current architecture.

### Notify maintainers

@marsam

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.27, NixOS, 24.05 (Uakari), 24.05.19700101.dirty`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(jack): `""`
 - nixpkgs: `/nix/store/bf6y30fpqizajg6wn2yq8c8x8gx0wwip-source`

```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/304841

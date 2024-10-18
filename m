From: "hughobrien" <hughobrien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python312Packages.graphite-web
Date: Fri, 18 Oct 2024 01:18:41 +0000
Message-ID: <349435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349435
X-GitHub-Login: hughobrien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build python312Packages.graphite-web

### Build log
```
❯ nix-build '<nixpkgs>' -A python312Packages.graphite-web
this derivation will be built:
  /nix/store/igzjqnl6fv5f651jsb2h4j3n7apvpvgj-python3.12-graphite-web-1.1.10.drv
building '/nix/store/igzjqnl6fv5f651jsb2h4j3n7apvpvgj-python3.12-graphite-web-1.1.10.drv'...
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing setuptools-build-hook
Using setuptoolsBuildPhase
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Running phase: unpackPhase
unpacking source archive /nix/store/ynwrlxinhgp62p6h6z4vfldammw3jqks-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file source/webapp/tests/test_worker_pool.py
Running phase: patchPhase
applying patch /nix/store/ddhk0lrg447svkdbqgzg460ha4gi7rgf-CVE-2022-4730.CVE-2022-4729.CVE-2022-4728.part-1.patch
patching file webapp/graphite/errors.py
patching file webapp/tests/base.py
patching file webapp/tests/test_xss.py
applying patch /nix/store/vq4kqh8ngyl0apkg9n96diqpdr274dls-CVE-2022-4730.CVE-2022-4729.CVE-2022-4728.part-2.patch
patching file webapp/content/js/dashboard.js
patching file webapp/graphite/dashboard/views.py
patching file webapp/graphite/errors.py
patching file webapp/graphite/util.py
patching file webapp/tests/base.py
patching file webapp/tests/test_dashboard.py
substituteStream() in derivation python3.12-graphite-web-1.1.10: WARNING: '--replace' is deprecated, use --replace-{fail,warn,quiet}. (file 'setup.py')
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing setuptoolsBuildPhase
Traceback (most recent call last):
  File "/build/source/nix_run_setup", line 8, in <module>
    exec(compile(getattr(tokenize, 'open', open)(__file__).read().replace('\\r\\n', '\\n'), __file__, 'exec'))
  File "setup.py", line 33, in <module>
    cf.readfp(StringIO(orig_setup_cfg), 'setup.cfg')
    ^^^^^^^^^
AttributeError: 'ConfigParser' object has no attribute 'readfp'. Did you mean: 'read'?
error: builder for '/nix/store/igzjqnl6fv5f651jsb2h4j3n7apvpvgj-python3.12-graphite-web-1.1.10.drv' failed with exit code 1;
       last 10 log lines:
       > no configure script, doing nothing
       > Running phase: buildPhase
       > Executing setuptoolsBuildPhase
       > Traceback (most recent call last):
       >   File "/build/source/nix_run_setup", line 8, in <module>
       >     exec(compile(getattr(tokenize, 'open', open)(__file__).read().replace('\\r\\n', '\\n'), __file__, 'exec'))
       >   File "setup.py", line 33, in <module>
       >     cf.readfp(StringIO(orig_setup_cfg), 'setup.cfg')
       >     ^^^^^^^^^
       > AttributeError: 'ConfigParser' object has no attribute 'readfp'. Did you mean: 'read'?
       For full logs, run 'nix log /nix/store/igzjqnl6fv5f651jsb2h4j3n7apvpvgj-python3.12-graphite-web-1.1.10.drv'.
```
### Additional context

Add any other context about the problem here.

As per the [python changelog](https://docs.python.org/3/whatsnew/3.12.html#configparser)

> [configparser.ConfigParser](https://docs.python.org/3/library/configparser.html#configparser.ConfigParser) no longer has a readfp method. Use [read_file()](https://docs.python.org/3/library/configparser.html#configparser.ConfigParser.read_file) instead.

### Notify maintainers

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
❯ nix-shell -p nix-info --run "nix-info -m"              
 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.2, NixOS, 24.11 (Vicuna), 24.11.20241006.c31898a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/rs4fjbnw4qx7ns2hzzrz2iz52va7vs5z-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/349435

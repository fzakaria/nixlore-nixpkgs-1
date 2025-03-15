From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3Packages.rubymarshal
Date: Sat, 15 Mar 2025 09:41:41 +0000
Message-ID: <390078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/390078
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce
```bash
nix-shell -p python3Packages.rubymarshal
```
### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

500 Internal Server Error (seriously, I can never seem to get Hydra's search to work properly. Was this ever tested recently?)

### Relevant log output
```console
repology-updater on  add-obtanium [+] via  v3.11.11 
❯ nix-shell -p python3Packages.rubymarshal
this derivation will be built:
  /nix/store/ih30p0mgzh4x7nvncfv8vqhddzyiidfq-python3.12-rubymarshal-1.2.8.drv
building '/nix/store/ih30p0mgzh4x7nvncfv8vqhddzyiidfq-python3.12-rubymarshal-1.2.8.drv'...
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
unpacking source archive /nix/store/78qzmwqdzkp8nhvyhmvhkcazwymng7qz-rubymarshal-1.2.8.tar.gz
source root is rubymarshal-1.2.8
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "rubymarshal-1.2.8/rubymarshal/writer.py"
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing setuptoolsBuildPhase
setup.py build flags: ''
Traceback (most recent call last):
  File "/build/rubymarshal-1.2.8/nix_run_setup", line 8, in <module>
    exec(compile(getattr(tokenize, 'open', open)(__file__).read().replace('\\r\\n', '\\n'), __file__, 'exec'))
                 ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/26yi95240650jxp5dj78xzch70i1kzlz-python3-3.12.9/lib/python3.12/tokenize.py", line 443, in open
    buffer = _builtin_open(filename, 'rb')
             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
FileNotFoundError: [Errno 2] No such file or directory: 'setup.py'
error: builder for '/nix/store/ih30p0mgzh4x7nvncfv8vqhddzyiidfq-python3.12-rubymarshal-1.2.8.drv' failed with exit code 1;
       last 25 log lines:
       > Sourcing pypa-install-hook
       > Using pypaInstallPhase
       > Sourcing python-imports-check-hook.sh
       > Using pythonImportsCheckPhase
       > Sourcing python-namespaces-hook
       > Sourcing python-catch-conflicts-hook.sh
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/78qzmwqdzkp8nhvyhmvhkcazwymng7qz-rubymarshal-1.2.8.tar.gz
       > source root is rubymarshal-1.2.8
       > setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "rubymarshal-1.2.8/rubymarshal/writer.py"
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
       > Executing setuptoolsBuildPhase
       > setup.py build flags: ''
       > Traceback (most recent call last):
       >   File "/build/rubymarshal-1.2.8/nix_run_setup", line 8, in <module>
       >     exec(compile(getattr(tokenize, 'open', open)(__file__).read().replace('\\r\\n', '\\n'), __file__, 'exec'))
       >                  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >   File "/nix/store/26yi95240650jxp5dj78xzch70i1kzlz-python3-3.12.9/lib/python3.12/tokenize.py", line 443, in open
       >     buffer = _builtin_open(filename, 'rb')
       >              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       > FileNotFoundError: [Errno 2] No such file or directory: 'setup.py'
       For full logs, run 'nix log /nix/store/ih30p0mgzh4x7nvncfv8vqhddzyiidfq-python3.12-rubymarshal-1.2.8.drv'.
```
### Additional context

*Technically* blocking https://github.com/NixOS/nixpkgs/issues/312744, although I'm not sure how much progress is being made over there.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.4, NixOS, 25.05 (Warbler), 25.05.19700101.dirty`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.25.5`
 - nixpkgs: `/nix/store/593xvgv994xlkm5mb7w4p1xxnzrs9wv6-source`

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/390078

From: "thrix" <thrix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: hatch
Date: Tue, 30 Apr 2024 23:00:10 +0000
Message-ID: <308121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/308121
X-GitHub-Login: thrix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. `nix shell nixpkgs#hatch`

### Build log
```
error: builder for '/nix/store/ka07hfapranqwyn75jmnxvw7vn6l3p49-hatch-1.9.0.drv' failed with exit code 1;
       last 25 log lines:
       > E       assert {} is {}
       > E        +  where {} = <tests.backend.builders.utils.MockBuilder object at 0x7ffff516af10>.project_config
       >
       > /build/hatch-1.9.0/tests/backend/builders/plugin/test_interface.py:65: AssertionError
       > ___________________________ TestDynamic.test_correct ___________________________
       > [gw15] linux -- Python 3.11.9 /nix/store/glfr70gi7hfaj50mwj2431p8bg60fhqw-python3-3.11.9/bin/python3.11
       >
       > self = <tests.backend.metadata.test_core.TestDynamic object at 0x7ffff4ec4710>
       > isolation = Path('/build/tmpnis8_81d')
       >
       >     def test_correct(self, isolation):
       >         dynamic = ['version']
       >         metadata = ProjectMetadata(str(isolation), None, {'project': {'dynamic': dynamic}})
       >     
       > >       assert metadata.core.dynamic is dynamic
       > E       AssertionError: assert ['version'] is ['version']
       > E        +  where ['version'] = <hatchling.metadata.core.CoreMetadata object at 0x7ffff55602d0>.dynamic
       > E        +    where <hatchling.metadata.core.CoreMetadata object at 0x7ffff55602d0> = <hatchling.metadata.core.ProjectMetadata object at 0x7ffff5740850>.core
       >
       > /build/hatch-1.9.0/tests/backend/metadata/test_core.py:87: AssertionError
       > =========================== short test summary info ============================
       > FAILED tests/backend/builders/plugin/test_interface.py::TestMetadata::test_core - assert {} is {}
       > FAILED tests/backend/metadata/test_core.py::TestDynamic::test_correct - AssertionError: assert ['version'] is ['version']
       > ================== 2 failed, 1603 passed, 99 skipped in 7.67s ==================
       > /nix/store/9wnvhjyxjykwn5y06xc9a2h8rs5fbfia-stdenv-linux/setup: line 1579: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/ka07hfapranqwyn75jmnxvw7vn6l3p49-hatch-1.9.0.drv'.
```
### Additional context

I run into this problem recently after updating to latest unstable packages.

### Notify maintainers

@stuebinm @onny @mweinelt

### Metadata
```
❯ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/mh3dkpww5py0fnrihk45pw7hvkj5fxxc-nix-info
copying path '/nix/store/mh3dkpww5py0fnrihk45pw7hvkj5fxxc-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.4-200.fc39.x86_64, Fedora Linux, 39 (Container Image), nobuild`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.21.1`
 - nixpkgs: `/var/home/user/.nix-defexpr/channels/nixpkgs`
```
## Links
I think this might be related to https://github.com/NixOS/nixpkgs/pull/297084

---
GitHub: https://github.com/NixOS/nixpkgs/issues/308121

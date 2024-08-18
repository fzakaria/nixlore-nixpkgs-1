From: "zubieta" <zubieta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: hatch 1.12.0
Date: Sun, 18 Aug 2024 09:20:40 +0000
Message-ID: <335561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335561
X-GitHub-Login: zubieta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. On a MacOS machine build *hatch* with `nix shell nixpkgs#hatch`.

### Build log

```
[user@system:~]$ nix shell nixpkgs#hatch
error: builder for '/nix/store/743kizkmgwnrll5v1na7fnhk7vm3dyvp-hatch-1.12.0.drv' failed with exit code 1;
       last 25 log lines:
       > ERROR tests/cli/python/test_install.py::test_already_installed_update_flag - shellingham.posix.ps.PsNotAvailable: ps not found
       > ERROR tests/cli/python/test_update.py::test_specific_location - shellingham.posix.ps.PsNotAvailable: ps not found
       > ERROR tests/cli/python/test_install.py::test_already_in_path[in_current_path] - shellingham.posix.ps.PsNotAvailable: ps not found
       > ERROR tests/cli/python/test_update.py::test_all - shellingham.posix.ps.PsNotAvailable: ps not found
       > ERROR tests/cli/python/test_install.py::test_already_in_path[in_new_path] - shellingham.posix.ps.PsNotAvailable: ps not found
       > ERROR tests/cli/python/test_find.py::test_not_installed - shellingham.posix.ps.PsNotAvailable: ps not found
       > ERROR tests/cli/python/test_install.py::test_private - shellingham.posix.ps.PsNotAvailable: ps not found
       > ERROR tests/cli/python/test_find.py::test_binary - shellingham.posix.ps.PsNotAvailable: ps not found
       > ERROR tests/cli/python/test_install.py::test_specific_location - shellingham.posix.ps.PsNotAvailable: ps not found
       > ERROR tests/cli/python/test_find.py::test_parent - shellingham.posix.ps.PsNotAvailable: ps not found
       > ERROR tests/cli/python/test_install.py::test_all - shellingham.posix.ps.PsNotAvailable: ps not found
       > ERROR tests/cli/python/test_install.py::test_unknown - shellingham.posix.ps.PsNotAvailable: ps not found
       > ERROR tests/cli/python/test_remove.py::test_not_installed - shellingham.posix.ps.PsNotAvailable: ps not found
       > ERROR tests/cli/python/test_install.py::test_incompatible_single - shellingham.posix.ps.PsNotAvailable: ps not found
       > ERROR tests/cli/python/test_remove.py::test_basic - shellingham.posix.ps.PsNotAvailable: ps not found
       > ERROR tests/cli/python/test_install.py::test_incompatible_all - shellingham.posix.ps.PsNotAvailable: ps not found
       > ERROR tests/cli/python/test_remove.py::test_specific_location - shellingham.posix.ps.PsNotAvailable: ps not found
       > ERROR tests/cli/python/test_install.py::test_installation - shellingham.posix.ps.PsNotAvailable: ps not found
       > ERROR tests/cli/python/test_remove.py::test_all - shellingham.posix.ps.PsNotAvailable: ps not found
       > ERROR tests/cli/python/test_show.py::test_nothing_installed - shellingham.posix.ps.PsNotAvailable: ps not found
       > ERROR tests/cli/python/test_show.py::test_some_installed - shellingham.posix.ps.PsNotAvailable: ps not found
       > ERROR tests/cli/python/test_show.py::test_all_installed - shellingham.posix.ps.PsNotAvailable: ps not found
       > ERROR tests/cli/python/test_show.py::test_specific_location - shellingham.posix.ps.PsNotAvailable: ps not found
       > ERROR tests/cli/python/test_show.py::test_outdated - shellingham.posix.ps.PsNotAvailable: ps not found
       > =========== 61 failed, 1481 passed, 53 skipped, 29 errors in 30.15s ============
       For full logs, run 'nix log /nix/store/743kizkmgwnrll5v1na7fnhk7vm3dyvp-hatch-1.12.0.drv'.
```

### Additional context

It looks like poetry was also missing the `ps` command on darwin and was fixed on #281397.

### Notify maintainers

@onny 

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
hese 3 paths will be fetched (1.03 MiB download, 8.14 MiB unpacked):
  /nix/store/06pkgcwpf8q94fvwb21mpkhm5qwpqswy-DarwinTools-1
  /nix/store/y5vj5wg6qb0fgiachlfc4ghnj6h7zkpr-bash-interactive-5.2p32
  /nix/store/rmf7c1pczsq36sl4sh4b5b8qg3cv9097-nix-info
copying path '/nix/store/06pkgcwpf8q94fvwb21mpkhm5qwpqswy-DarwinTools-1' from 'https://cache.nixos.org'...
copying path '/nix/store/y5vj5wg6qb0fgiachlfc4ghnj6h7zkpr-bash-interactive-5.2p32' from 'https://cache.nixos.org'...
copying path '/nix/store/rmf7c1pczsq36sl4sh4b5b8qg3cv9097-nix-info' from 'https://cache.nixos.org'...
install: skipping file '/dev/fd/63', as it was replaced while being copied
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.5.0, macOS 14.5`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.23.3`
 - nixpkgs: `/nix/store/54rrlalsr04pf1kndablzqhvkfmgy7id-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/335561

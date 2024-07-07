From: "JoNilsson" <JoNilsson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cdemu Fails to Run Due to ImportError
Date: Sun, 07 Jul 2024 07:29:01 +0000
Message-ID: <325191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325191
X-GitHub-Login: JoNilsson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug:

Attempting to run `cdemu`, but encounter an error which prevents successful run.
when checking the status with command `cdemu status` results in an `ImportError` related to `GLib`.
Below is the detailed traceback from the command.

### Steps To Reproduce

1. Try to run `cdemu`, does not run.
2. Execute the command `cdemu status` in the terminal.

Output of command;
```sh
Traceback (most recent call last):
  File "/nix/store/ii25vcywqfbmkw3lzpr1fagj1ndxynwr-cdemu-client-3.2.5/bin/.cdemu-wrapped", line 33, in <module>
    from gi.repository import GLib
  File "/nix/store/40cddha2iiqzbqd6dpal3rlrgvb4p0yc-python3.11-pygobject-3.48.2/lib/python3.11/site-packages/gi/importer.py", line 133, in create_module
    raise ImportError('cannot import name %s, '
ImportError: cannot import name GLib, introspection typelib not found

```
### Expected behavior
`cdemu` should build, install and run.  The `cdemu status` command should execute without any errors, displaying the current status of cdemu.

### Screenshots
n/a

### Notify maintainers
Herwig Hochleitner aka @bendlas

### Metadata
```console
[nix-shell:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.30-rt30, NixOS, 24.05 (Uakari), 24.05.20240507.b211b39`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `""`
 - nixpkgs: `/nix/store/f0ssy3p6898x9k880l23mhd0fl6rvrb2-source`
```
---

---
GitHub: https://github.com/NixOS/nixpkgs/issues/325191

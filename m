From: "widlarizer" <widlarizer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Python libclang bindings can't see standard headers
Date: Wed, 03 Apr 2024 14:12:13 +0000
Message-ID: <301249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301249
X-GitHub-Login: widlarizer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When using libclang Python bindings, standard headers are missing. May be related to #141262

### Steps To Reproduce
```
$ nix-shell -p "(python3.withPackages (ps: [ps.libclang]))"
$ python
Python 3.11.8 (main, Feb  6 2024, 21:21:21) [GCC 13.2.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import clang.cindex as ci
>>> index = ci.Index.create()
>>> translation_unit = index.parse("libclangrepro.c")
>>> print(list(translation_unit.diagnostics))
[<Diagnostic severity 4, location <SourceLocation file 'libclangrepro.c', line 1, column 10>, spelling "'stdio.h' file not found">]
>>> exit()
$ cat libclangrepro.c
#include <stdio.h>
```
Adding -v into the arguments: `translation_unit = index.parse("libclangrepro.c", args=["-v"])`
Prints this:
```
clang version 17.0.6
Target: x86_64-unknown-linux-gnu
Thread model: posix
InstalledDir:
ignoring nonexistent directory "lib/clang/17/include"
#include "..." search starts here:
#include <...> search starts here:
 .
End of search list.
```
### Expected behavior
stdio.h is found

### Notify maintainers

@lilyinstarlight

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.22, NixOS, 24.05 (Uakari), 24.05pre600876.20f77aa09916`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(emil): `""`
 - channels(root): `"nixos, unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/301249

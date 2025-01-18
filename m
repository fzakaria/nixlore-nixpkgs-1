From: "sanngridhr" <sanngridhr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: slade: wxwidgets fails to build
Date: Sat, 18 Jan 2025 19:42:08 +0000
Message-ID: <374874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374874
X-GitHub-Login: sanngridhr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

wxwidgets fails to build for one reason or another

### Steps to reproduce

1. `nix profile install nixpkgs#slade`

### Expected behaviour

SLADE installed

### Screenshots

_No response_

### Relevant log output

```console
--- stdout output ---
orest ~ > NIXPKGS_ALLOW_INSECURE=1 nix profile install nixpkgs#slade --impure
error: builder for '/nix/store/ws2kinq716dmvfbnbbbp18zffa5kf16y-wxwidgets-3.2.6.drv' failed with exit code 1;
       last 15 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/xn88dcb93mwy7lj33k1lg2fljgkfbzcr-source
       > source root is source
       > Running phase: patchPhase
       > applying patch /nix/store/zmh3sbj1mj617lr6q8npzd026skyrs03-425d9455e8307c1267a79d47d77e3dafeb4d86de.patch
       > patching file include/wx/arrstr.h
       > patching file include/wx/defs.h
       > Reversed (or previously applied) patch detected!  Assume -R? [n]
       > Apply anyway? [n]
       > Skipping patch.
       > 1 out of 1 hunk ignored -- saving rejects to file include/wx/defs.h.rej
       > patching file include/wx/dynarray.h
       > patching file interface/wx/arrstr.h
       > patching file interface/wx/dynarray.h
       > patching file tests/arrays/arrays.cpp
       For full logs, run 'nix log /nix/store/ws2kinq716dmvfbnbbbp18zffa5kf16y-wxwidgets-3.2.6.drv'.
error: 1 dependencies of derivation '/nix/store/sliwlbvwzrsdh3qk3fbxb4n3f22f2wkk-slade-3.2.5.drv' failed to build

--- full logs ---
orest ~ > nix log /nix/store/ws2kinq716dmvfbnbbbp18zffa5kf16y-wxwidgets-3.2.6.drv
warning: The interpretation of store paths arguments ending in `.drv` recently changed. If this command is now failing try again with '/nix/store/ws2kinq716dmvfbnbbbp18zffa5kf16y-wxwidgets-3.2.6.drv^*'
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/xn88dcb93mwy7lj33k1lg2fljgkfbzcr-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/zmh3sbj1mj617lr6q8npzd026skyrs03-425d9455e8307c1267a79d47d77e3dafeb4d86de.patch
patching file include/wx/arrstr.h
patching file include/wx/defs.h
Reversed (or previously applied) patch detected!  Assume -R? [n]
Apply anyway? [n]
Skipping patch.
1 out of 1 hunk ignored -- saving rejects to file include/wx/defs.h.rej
patching file include/wx/dynarray.h
patching file interface/wx/arrstr.h
patching file interface/wx/dynarray.h
patching file tests/arrays/arrays.cpp
```

### Additional context

_No response_

### System metadata

orest ~ > nix-shell -p nix-info --run "nix-info -m"
fetching path input 'path:/nix/store/mr3pq6jnd0j7vny01q8r8a2ij8z2mn2d-source'
install: cannot remove '/tmp/env-vars': Operation not permitted
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.68, NixOS, 24.11 (Vicuna), 24.11.20241231.edf04b7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.1
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/orest/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/orest/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/orest/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/orest/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf:/nix/store/qvpmfwqfigj1y1jqpdz075ycxgqkhdw5-gnome-settings-daemon-47.2/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/bimspgs3cpapsbz7a2vi690916fgrvs5-lix-2.91.1/share`
 - channels(root): `""`
 - nixpkgs: `/nix/store/mr3pq6jnd0j7vny01q8r8a2ij8z2mn2d-source`

### Notify maintainers

@abbradar @tfmoraes 
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/374874

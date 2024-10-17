From: "pbek" <pbek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pingu
Date: Thu, 17 Oct 2024 07:57:07 +0000
Message-ID: <349228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349228
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. `nix-shell -p ping`

### Build log

```
> nix-shell -p pingu
this derivation will be built:
  /nix/store/qmas117a83a9my5n5scy0gbgis2cbal2-pingu-0.0.5.drv
building '/nix/store/qmas117a83a9my5n5scy0gbgis2cbal2-pingu-0.0.5.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/2x0mm1vsxqhzx870y98j1854nf6klhj5-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
Running phase: buildPhase
Building subPackage .
# github.com/sheepla/pingu
link: golang.org/x/net/internal/socket: invalid reference to syscall.recvmsg
error: builder for '/nix/store/qmas117a83a9my5n5scy0gbgis2cbal2-pingu-0.0.5.drv' failed with exit code 1;
       last 10 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/2x0mm1vsxqhzx870y98j1854nf6klhj5-source
       > source root is source
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > Running phase: buildPhase
       > Building subPackage .
       > # github.com/sheepla/pingu
       > link: golang.org/x/net/internal/socket: invalid reference to syscall.recvmsg
       For full logs, run 'nix log /nix/store/qmas117a83a9my5n5scy0gbgis2cbal2-pingu-0.0.5.drv'.




> nix log /nix/store/qmas117a83a9my5n5scy0gbgis2cbal2-pingu-0.0.5.drv
warning: The interpretation of store paths arguments ending in `.drv` recently changed. If this command is now failing try again with '/nix/store/qmas117a83a9my5n5scy0gbgis2cbal2-pingu-0.0.5.drv^*'
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/2x0mm1vsxqhzx870y98j1854nf6klhj5-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Building subPackage .
# github.com/sheepla/pingu
link: golang.org/x/net/internal/socket: invalid reference to syscall.recvmsg
```

### Additional context

In the current nixos unstable pingu doesn't seem to build any more and it currently isn' cached (yet?).

### Notify maintainers

@CactiChameleon9

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.56, NixOS, 24.11 (Vicuna), 24.11.20241014.a3c0b3b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.9`
 - channels(root): `"nixos"`
 - nixpkgs: `/run/current-system/nixpkgs`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/349228

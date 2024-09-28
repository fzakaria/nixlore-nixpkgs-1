From: "vytskalt" <vytskalt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pkgsCross.aarch64-multiplatform.bun
Date: Sat, 28 Sep 2024 13:23:23 +0000
Message-ID: <345096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345096
X-GitHub-Login: vytskalt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Run `nix build nixpkgs#pkgsCross.aarch64-multiplatform.bun -v -L`

### Build log

```
@nix { "action": "setPhase", "phase": "unpackPhase" }
Running phase: unpackPhase
unpacking source archive /nix/store/dmqvsvzqnrq0ka8wqp1jmpn9njf29qhy-bun-linux-aarch64.zip
source root is bun-linux-aarch64
setting SOURCE_DATE_EPOCH to timestamp 1715351892 of file bun-linux-aarch64/bun
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "installPhase" }
Running phase: installPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
Running phase: fixupPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/asn1pwly24xy0b8pjawp2qr64k201fza-bun-1.1.8
shrinking /nix/store/asn1pwly24xy0b8pjawp2qr64k201fza-bun-1.1.8/bin/bun
checking for references to /build/ in /nix/store/asn1pwly24xy0b8pjawp2qr64k201fza-bun-1.1.8...
patching script interpreter paths in /nix/store/asn1pwly24xy0b8pjawp2qr64k201fza-bun-1.1.8
stripping (with command aarch64-unknown-linux-gnu-strip and flags -S -p) in  /nix/store/asn1pwly24xy0b8pjawp2qr64k201fza-bun-1.1.8/bin
automatically fixing dependencies for ELF files
{'append_rpaths': [],
 'extra_args': [],
 'ignore_missing': [],
 'libs': [PosixPath('/nix/store/mp82qmf1kg40ygl3jg3zn9m0w89acl6b-openssl-aarch64-unknown-linux-gnu-3.0.14-dev/lib'),
          PosixPath('/nix/store/zgjjmrddqpvnddnj7pijl3vxr52m854s-openssl-aarch64-unknown-linux-gnu-3.0.14-bin/lib'),
          PosixPath('/nix/store/vhk7wgjna1qjy44ggmw2bd9iw46jqlib-openssl-aarch64-unknown-linux-gnu-3.0.14/lib')],
 'paths': [PosixPath('/nix/store/asn1pwly24xy0b8pjawp2qr64k201fza-bun-1.1.8')],
 'recursive': True,
 'runtime_dependencies': []}
setting interpreter of /nix/store/asn1pwly24xy0b8pjawp2qr64k201fza-bun-1.1.8/bin/bun
searching for dependencies of /nix/store/asn1pwly24xy0b8pjawp2qr64k201fza-bun-1.1.8/bin/bun
auto-patchelf: 0 dependencies could not be satisfied
rewriting symlink /nix/store/asn1pwly24xy0b8pjawp2qr64k201fza-bun-1.1.8/bin/bunx to be relative to /nix/store/asn1pwly24xy0b8pjawp2qr64k201fza-bun-1.1.8
@nix { "action": "setPhase", "phase": "postPatchelf" }
Running phase: postPatchelf
/nix/store/y870d1q3pn4p0ad0l92c8m1pqqaakl37-stdenv-linux/setup: line 1579: postPatchelf: command not found```
```

### Additional context

This is a workaround:
```nix
(final: prev: {
  bun = prev.bun.overrideAttrs(final: prev: {
    postPhases = [];
  });
})
```
Not sure how it's supposed to be fixed properly though.

### Notify maintainers

@DAlperin @thilobillerbeck @cdmistman @coffeeispower 

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.45, NixOS, 24.05 (Uakari), 24.05.20240811.a731b45`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - nixpkgs: `/nix/store/33czqj5qhdnrq4kkf72p7h34g58f3zgb-source````
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/345096

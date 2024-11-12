From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: autoraise (Darwin) due to use of private API
Date: Tue, 12 Nov 2024 20:11:26 +0000
Message-ID: <355504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355504
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. On darwin, `nix-build -A autoraise`
2. The build fails due to the private "skylite" API no longer being available.

### Build log

```sh
error: builder for '/nix/store/b7p50536m4mafjc10ndzx6nw1m93bmnl-autoraise-5.3.drv' failed with exit code 1;
       last 8 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/948bgzymh33icqvc4y22ncs8gib0d6mc-source
       > source root is source
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: buildPhase
       > ld: framework not found SkyLight
       > clang-16: error: linker command failed with exit code 1 (use -v to see invocation)```
```

### Additional context

See the [autoraise Makefile](https://github.com/sbmpost/AutoRaise/blob/641f1a3be0898222dd0e2455767fcd43b9731e8b/Makefile#L1)

### Notify maintainers

@NickHu

### Metadata

```sh
 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.1.0, macOS 15.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/355504

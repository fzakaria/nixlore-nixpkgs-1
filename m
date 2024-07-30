From: "widlarizer" <widlarizer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: OpenROAD - upgrade attempt
Date: Tue, 30 Jul 2024 12:03:56 +0000
Message-ID: <331075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331075
X-GitHub-Login: widlarizer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. `nix shell nixpkgs#openroad`
2. or rather `nix shell -L github:widlarizer/nixpkgs/emil/openroad-update-fail#openroad`

### Build log

The [first problem](https://github.com/swig/swig/issues/2887) is swig 4.2 with `-external-runtime` breaking with Tcl 8.6. This manifests as `‘Tcl_Size’ was not declared in this scope`. Working around this with a patch like in [FreeBSD](https://github.com/freebsd/freebsd-ports/blob/b5f1716bc3f4dd543ba76d3b01a2593e0e588edb/cad/openroad/files/patch-swig-tcl86#L15) fixes this problem. Then we get to the next problem which is an instance of https://github.com/The-OpenROAD-Project/OpenROAD/pull/3643

```
Running phase: installCheckPhase
ERROR: Something is wrong with flag 'flagfile' in file 'build/source/absl/flags/parse.cc'. One possibility: file 'build/source/absl/flags/parse.cc' is being linked both statically and dynamically into this executable. e.g. some files listed as srcs to a test and also listed as srcs of some shared lib deps of the same test
```

As originally reported by a macOS user, this can be mitigated with `brew install or-tools` upfront. I don't know how to interpret that in the nix world. That is the core of this issue.

### Notify maintainers

@trepetti 

### Metadata

```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.41, NixOS, 24.11 (Vicuna), 24.11pre655874.68c9ed8bbed9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"nixos, nixos-23.05-23.05"`
 - channels(emil): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/331075

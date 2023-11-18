From: "khaled" <khaled@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: norouter
Date: Sat, 18 Nov 2023 22:20:23 +0000
Message-ID: <268381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268381
X-GitHub-Login: khaled
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build norouter

### Build log

```
$ NIXPKGS_ALLOW_BROKEN=1 nix build -L --impure nixpkgs#norouter
norouter> unpacking sources
norouter> unpacking source archive /nix/store/cds2lcv7iwp5sdak9cwhdzx58r3ll45p-source
norouter> source root is source
norouter> patching sources
norouter> updateAutotoolsGnuConfigScriptsPhase
norouter> configuring
norouter> building
norouter> Building subPackage ./cmd/norouter
norouter> package github.com/norouter/norouter/cmd/norouter
norouter>       imports github.com/norouter/norouter/pkg/agent
norouter>       imports github.com/norouter/norouter/pkg/agent/dns
norouter>       imports gvisor.dev/gvisor/pkg/tcpip/adapters/gonet
norouter>       imports gvisor.dev/gvisor/pkg/tcpip/stack
norouter>       imports gvisor.dev/gvisor/pkg/sync/locking
norouter>       imports gvisor.dev/gvisor/pkg/gohacks: build constraints exclude all Go files in /build/source/vendor/gvisor.dev/gvisor/pkg/gohacks
norouter> running tests
norouter> package github.com/norouter/norouter/cmd/norouter
norouter>       imports github.com/norouter/norouter/pkg/agent
norouter>       imports github.com/norouter/norouter/pkg/agent/dns
norouter>       imports gvisor.dev/gvisor/pkg/tcpip/adapters/gonet
norouter>       imports gvisor.dev/gvisor/pkg/tcpip/stack
norouter>       imports gvisor.dev/gvisor/pkg/sync/locking
norouter>       imports gvisor.dev/gvisor/pkg/gohacks: build constraints exclude all Go files in /build/source/vendor/gvisor.dev/gvisor/pkg/gohacks
norouter> installing
norouter> post-installation fixup
norouter> shrinking RPATHs of ELF executables and libraries in /nix/store/q4fbxiwcbw4dd5j8bchji8akhclgax55-norouter-0.6.5
norouter> checking for references to /build/ in /nix/store/q4fbxiwcbw4dd5j8bchji8akhclgax55-norouter-0.6.5...
norouter> patching script interpreter paths in /nix/store/q4fbxiwcbw4dd5j8bchji8akhclgax55-norouter-0.6.5
norouter> running install tests
norouter> /nix/store/bbxdw4rgwwl3gnajri82yidr1nlsfskf-stdenv-linux/setup: line 1598: /nix/store/q4fbxiwcbw4dd5j8bchji8akhclgax55-norouter-0.6.5/bin/norouter: No such file or directory

```

### Additional context

It was marked as broken in [this PR](https://github.com/NixOS/nixpkgs/pull/259253).  The [commit](https://github.com/NixOS/nixpkgs/pull/259253/commits/0d1cf4fe6adca52c3ed700a28d3b5df463df2d85#diff-0ec68da94ec55bdad0fac7646989190ca7228828578c9cccb71db1e2d546f29cR34) says "out is empty".


### Notify maintainers

@blaggacao 

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"

$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.60, NixOS, 23.11 (Tapir), 23.11.20231102.fa804ed`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.1`
 - channels(doos): `""`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos
 - 
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/268381

From: "leon-thomm" <leon-thomm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Lzma data corruption issues behind proxy
Date: Tue, 25 Jun 2024 08:18:52 +0000
Message-ID: <322341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322341
X-GitHub-Login: leon-thomm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

On a NixOS machine running behind a TLS intercepting proxy, building derivations causing lots of dependency fetches from `cache.nixos.org` often fails with Lzma data corruption errors. Simply running the build again succeeds, or fails with the same error when fetching another dependency. I often need to run `nix-build` a dozen times to finally fully succeed.

I cannot 100% confirm this is due to the proxy, but I am building the same expressions on other systems not behind the proxy, where I never run into this problem. If you experience similar problems and have more context, please add it to this issue.

### Steps To Reproduce

1. Run behind a TLS intercepting proxy.
2. Define a derivation whose build will download lots of dependencies, e.g. by fixing nixpkgs to a random revision.
3. Run `nix-build` and observe errors, looking roughly like this:
```
$ nix-build
these 35 derivations will be built:
  /nix/store/1g57zjb3yqmp6l06x3bnmg3q7058k6gd-linux-6.6.35-modules.drv
  /nix/store/wkj8mxwlczfsdn6d04l6y6n3fvf3haik-perl-5.38.2-env.drv
  /nix/store/9yhy61ilxxb4619kp4jw2l8zb1640xzv-nixos-container.drv
  /nix/store/3vr1d4i4gvhbyvx5r8mhm6w4x6n28nrs-reload-container.drv
<--snip-->
  /nix/store/4spb3yavf0bznj1l1ax59yvlj5phjgws-vm-test-run-my-basic-test.drv
these 103 paths will be fetched (330.16 MiB download, 1278.32 MiB unpacked):
  /nix/store/a9ny340wpz79v8lk059c10gh4dqbll94-cmake-3.29.2
  /nix/store/46zadiib1ird939ga8sm66lp5hyi6kg4-doxygen-1.10.0
  /nix/store/azc7lzfv90q7xbf2vlpplv9li4c86gi6-elfutils-0.191-dev
  /nix/store/6xb2prx9lb6pnwwxjqzp7bn3bvwpdmnh-gcc-11.4.0
<--snip-->
  /nix/store/9pfkqycg9vwvqv35amxirzm6fbv29jz1-stdenv-linux
  /nix/store/dd7nxjnni7nzm0846fq5xrm89ais5lwz-stdenv-linux
copying path '/nix/store/llmjvk4i2yncv8xqdvs4382wr3kgdmvp-gcc-13.2.0' from 'https://cache.nixos.org'...
<--snip-->
copying path '/nix/store/gc227adca4h708n907dv7n9hdvlnziwr-perl5.38.2-IO-Socket-SSL-2.083' from 'https://cache.nixos.org'...
copying path '/nix/store/8ifhqnifz3fscfwk9590mjknyycxvlyk-perl5.38.2-Net-SMTP-SSL-1.04' from 'https://cache.nixos.org'...
error: failed to read compressed data (Lzma library error: Corrupted input data)
error: some substitutes for the outputs of derivation '/nix/store/x2is5phrzykfzjbafr6w9r2aj285b2hz-qemu-host-cpu-only-for-vm-tests-8.2.5.drv' failed (usually happens due to networking issues); try '--fallback' to build derivation from source
error: some substitutes for the outputs of derivation '/nix/store/8lx5ybizgwap48a9ki7hkmj0007i6hc6-nixos-test-driver-1.1.drv' failed (usually happens due to networking issues); try '--fallback' to build derivation from source

$ nix-build
these 33 derivations will be built:
  /nix/store/wkj8mxwlczfsdn6d04l6y6n3fvf3haik-perl-5.38.2-env.drv
  /nix/store/9yhy61ilxxb4619kp4jw2l8zb1640xzv-nixos-container.drv
<--snip-->
these 12 paths will be fetched (130.71 MiB download, 774.08 MiB unpacked):
  /nix/store/6xb2prx9lb6pnwwxjqzp7bn3bvwpdmnh-gcc-11.4.0
<--snip-->
copying path '/nix/store/llmjvk4i2yncv8xqdvs4382wr3kgdmvp-gcc-13.2.0' from 'https://cache.nixos.org'...
<--snip-->
building '/nix/store/8wivml7qv4wys5n2fkpdm886fl6hir1a-unit-qemu-guest-agent.service.drv'...
<--snip-->
/nix/store/1af6gv2xvh1gb64hvmqnn8znfr5w5fb8-nixos-test-driver-my-basic-test
```
### Expected behavior

A passing build.

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.88, NixOS, 23.11 (Tapir), 23.11.6759.0638fe2715d9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.11, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/322341

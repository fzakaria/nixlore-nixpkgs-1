From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pingvin-share-backend: incompatible prisma-engines
Date: Thu, 27 Feb 2025 17:29:02 +0000
Message-ID: <385601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385601
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

I suspect the issue is that the `prisma` library (from npm - 5.19.1) and `prisma-engines` (from nixpkgs - 6.3.0) are out of sync.

### Steps to reproduce

Start `pingvin-share-backend`

### Expected behaviour

It should start

### Screenshots

_No response_

### Relevant log output
```console
Feb 27 18:17:38 server prisma[2345351]: Running seed command `ts-node prisma/seed/config.seed.ts` ...
Feb 27 18:17:40 server prisma[2345372]: thread '<unnamed>' panicked at query-engine/query-engine-node-api/src/engine.rs:76:45:
Feb 27 18:17:40 server prisma[2345372]:             Failed to deserialize constructor options.
Feb 27 18:17:40 server prisma[2345372]:             This usually happens when the javascript object passed to the constructor is missing
Feb 27 18:17:40 server prisma[2345372]:             properties for the ConstructorOptions fields that must have some value.
Feb 27 18:17:40 server prisma[2345372]:             If you set some of these in javascript through environment variables, make sure there are
Feb 27 18:17:40 server prisma[2345372]:             values for data_model, log_level, and any field that is not Option<T>
Feb 27 18:17:40 server prisma[2345372]:             : Error { status: InvalidArg, reason: "missing field `enableTracing`", maybe_raw: 0x0 }
Feb 27 18:17:40 server prisma[2345372]: note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
Feb 27 18:17:40 server prisma[2345372]: fatal runtime error: failed to initiate panic, error 5
Feb 27 18:17:41 server systemd-coredump[2345409]: [🡕] Process 2345372 (ts-node) of user 985 dumped core.

                                                  Module libquery_engine.node without build-id.
                                                  Module libicudata.so.76 without build-id.
                                                  Module libgcc_s.so.1 without build-id.
                                                  Module libstdc++.so.6 without build-id.
                                                  Module libicuuc.so.76 without build-id.
                                                  Module libicui18n.so.76 without build-id.
                                                  Module libz.so.1 without build-id.
                                                  Stack trace of thread 2345372:
                                                  #0  0x00007f80daa9916c __pthread_kill_implementation (libc.so.6 + 0x9916c)
                                                  #1  0x00007f80daa40e86 raise (libc.so.6 + 0x40e86)
                                                  #2  0x00007f80daa2893a abort (libc.so.6 + 0x2893a)
                                                  #3  0x00007f809ba5ba7a n/a (libquery_engine.node + 0xa5ba7a)
                                                  #4  0x00007f809ba4679d n/a (libquery_engine.node + 0xa4679d)
                                                  #5  0x00007f809ba463b1 n/a (libquery_engine.node + 0xa463b1)
                                                  #6  0x00007f809ba48478 n/a (libquery_engine.node + 0xa48478)
                                                  #7  0x00007f809ba483d9 n/a (libquery_engine.node + 0xa483d9)
                                                  #8  0x00007f809ba45cec n/a (libquery_engine.node + 0xa45cec)
                                                  #9  0x00007f809b0af44f n/a (libquery_engine.node + 0xaf44f)
                                                  #10 0x00007f809b0afab5 n/a (libquery_engine.node + 0xafab5)
                                                  #11 0x00007f809b14d8a1 n/a (libquery_engine.node + 0x14d8a1)
                                                  #12 0x00007f809b146a00 n/a (libquery_engine.node + 0x146a00)
                                                  #13 0x0000000000e150e4 n/a (n/a + 0x0)
                                                  #14 0x00000000011b04e5 n/a (n/a + 0x0)
                                                  #15 0x00000000011b087d n/a (n/a + 0x0)
                                                  #16 0x00007f80cfeac3b6 n/a (n/a + 0x0)
                                                  #17 0x00007f80cfe0e3bc n/a (n/a + 0x0)
                                                  #18 0x00007f80cffa24e9 n/a (n/a + 0x0)
                                                  #19 0x00007f80cfe0d8de n/a (n/a + 0x0)
                                                  #20 0x00007f80cfe4c9c3 n/a (n/a + 0x0)
                                                  #21 0x00007f80cff2b275 n/a (n/a + 0x0)
                                                  #22 0x00007f80cfe3c919 n/a (n/a + 0x0)
                                                  #23 0x00007f80cfe0b403 n/a (n/a + 0x0)
                                                  #24 0x00000000012d60ad n/a (n/a + 0x0)
                                                  #25 0x00000000012d7427 n/a (n/a + 0x0)
                                                  #26 0x000000000130c1fc n/a (n/a + 0x0)
                                                  #27 0x000000000130c56b n/a (n/a + 0x0)
                                                  #28 0x00007f80cfe0f5e2 n/a (n/a + 0x0)
                                                  #29 0x00007f80b039b6da n/a (n/a + 0x0)
                                                  #30 0x00007f80cfe0b4dc n/a (n/a + 0x0)
                                                  #31 0x00007f80cfe0b203 n/a (n/a + 0x0)
                                                  #32 0x00000000012d5e85 n/a (n/a + 0x0)
                                                  #33 0x00000000012d6d36 n/a (n/a + 0x0)
                                                  #34 0x000000000116f791 n/a (n/a + 0x0)
                                                  #35 0x0000000000d6e574 n/a (n/a + 0x0)
                                                  #36 0x0000000000d6e96f n/a (n/a + 0x0)
                                                  #37 0x0000000000d9074d n/a (n/a + 0x0)
                                                  #38 0x000000000100fe1c n/a (n/a + 0x0)
                                                  #39 0x00007f80dc33970c uv__wait_children (libuv.so.1 + 0x1c70c)
                                                  #40 0x00007f80dc33b0ff uv__signal_event (libuv.so.1 + 0x1e0ff)
                                                  #41 0x00007f80dc344d5d uv__io_poll (libuv.so.1 + 0x27d5d)
                                                  #42 0x00007f80dc330326 uv_run (libuv.so.1 + 0x13326)
                                                  #43 0x0000000000d6fc23 n/a (n/a + 0x0)
                                                  #44 0x0000000000eee8ba n/a (n/a + 0x0)
                                                  #45 0x0000000000eeecbc n/a (n/a + 0x0)
                                                  #46 0x0000000000e3ec35 n/a (n/a + 0x0)
                                                  #47 0x00007f80daa2a1fe __libc_start_call_main (libc.so.6 + 0x2a1fe)
                                                  #48 0x00007f80daa2a2b9 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x2a2b9)
                                                  #49 0x0000000000d5d675 n/a (n/a + 0x0)
                                                  ELF object binary architecture: AMD x86-64
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.16, NixOS, 25.05 (Warbler), 25.05.20250224.0196c01`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.1
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/user/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/user/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/user/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/user/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/zm68nasdmai8qzgzlb55m10mrl93dzqd-lix-2.91.1/share`
 - channels(user): `""`
 - channels(root): `"nixos-20.03.2107.70717a337f7"`
 - nixpkgs: `/nix/store/593xvgv994xlkm5mb7w4p1xxnzrs9wv6-source`

### Notify maintainers

@RatCornu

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
GitHub: https://github.com/NixOS/nixpkgs/issues/385601

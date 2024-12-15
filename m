From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] qemu: 9.1.1 -> 9.1.2
Date: Sun, 15 Dec 2024 23:12:49 +0000
Message-ID: <364701.c2544163468@nixpkgs.nixlore.dev>
In-Reply-To: <364701@nixpkgs.nixlore.dev>
References: <364701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364701#issuecomment-2544163468
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TL:DR: I think at least on `linux` the PR is fine.

At least on `darwin` it's a build timeout (overloaded builder?):

> error: building of '/nix/store/9rk2k87rir15g5mxd2dbmjzln7pf5564-qemu-9.1.2.drv^out' from .drv file timed out after 3600 seconds

`linux` one also look like a test timeout (also overloaded builder?):

```diff
+ write failed: Connection timed out
- wrote 524288/524288 bytes at offset 524288
```

I run `9.1.2` locally from `master` for a few days, thus it's ont completely broken:

```
$ qemu-system-x86_64 --version
QEMU emulator version 9.1.2
Copyright (c) 2003-2024 Fabrice Bellard and the QEMU Project developers
```

Running test on `x86_64-linux` locally now.

`master` is fine:

```
$ nix build --no-link github:NixOS/nixpkgs/master#qemu{,.tests.{qemu-tests,qemu-utils-builds}} --print-out-paths
/nix/store/y1rb8mp6r8qla6n1w1v6m9bm9jgy8wfq-qemu-9.1.2
/nix/store/wgx1k0fkp2s1cwwgmksiqnqqfyhk5ffa-qemu-9.1.2
/nix/store/3qikg12i0sxgcji1sw623m9bxidsskk0-qemu-utils-9.1.2
```

`24.11` release before the PR also works (though some tests are timing out occasionally):

```
$ nix build --no-link github:NixOS/nixpkgs/release-24.11#qemu{,.tests.{qemu-tests,qemu-utils-builds}} --print-out-paths
/nix/store/6h61kv9h9pazb1y2kmy915izhjhnvc3r-qemu-9.1.1
/nix/store/ni6qihmn9qraqj6fy4widfg2hq8dngc0-qemu-9.1.1
/nix/store/sli3p52rqg8rbgwy0q6g136b1wnlmqrw-qemu-utils-9.1.1
```

This PR also passes for me both before and after the merge (same hash):

```
$ nix build --no-link github:NixOS/nixpkgs/pull/364701/head#qemu{,.tests.{qemu-tests,qemu-utils-builds}} --print-out-paths
/nix/store/qj0z9jn23gmdidsvr3m9vwkf9yda2fa4-qemu-9.1.2
/nix/store/8gvc6nxihyr2iigk9802dpdasq1jwby3-qemu-9.1.2
/nix/store/sr4c9s1v1n61nc42fnnbly9g0jnq9jaz-qemu-utils-9.1.2

$ nix build --no-link github:NixOS/nixpkgs/pull/364701/merge#qemu{,.tests.{qemu-tests,qemu-utils-builds}} --print-out-paths
/nix/store/qj0z9jn23gmdidsvr3m9vwkf9yda2fa4-qemu-9.1.2
/nix/store/8gvc6nxihyr2iigk9802dpdasq1jwby3-qemu-9.1.2
/nix/store/sr4c9s1v1n61nc42fnnbly9g0jnq9jaz-qemu-utils-9.1.2
```

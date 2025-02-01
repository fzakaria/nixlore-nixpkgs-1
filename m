From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pkgsLLVM.screen
Date: Sat, 01 Feb 2025 00:38:06 +0000
Message-ID: <378386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/378386
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

1. Build `pkgsLLVM.screen`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

N/A

### Relevant log output

```console
screen> Running phase: checkPhase
screen> check flags: SHELL=/nix/store/xgvqbslsa5km8q1bkhlhdr3r5kxblvn6-bash-5.2p37/bin/bash VERBOSE=y check
screen> aarch64-unknown-linux-gnu-clang -c -iquote. -DSCREENENCODINGS='"/nix/store/gpv5zw5mknhy861ypj262xf0xp558q6n-screen-aarch64-unknown-linux-gnu-5.0.0/share/screen/utf8encodings"' -DBUILD_DATE='"2024-08-28 19:08:22"' -g -O2 -Wall -Wextra -std=c17 tests/mallocmock.c -o tests/mallocmock.o
screen> aarch64-unknown-linux-gnu-clang -iquote. -DSCREENENCODINGS='"/nix/store/gpv5zw5mknhy861ypj262xf0xp558q6n-screen-aarch64-unknown-linux-gnu-5.0.0/share/screen/utf8encodings"' -DBUILD_DATE='"2024-08-28 19:08:22"' -g -O2 -Wall -Wextra -std=c17 tests/test-winmsgbuf.c -o tests/test-winmsgbuf winmsgbuf.o tests/mallocmock.o
screen> aarch64-unknown-linux-gnu-ld: error: undefined symbol: mallocmock_reset
screen> >>> referenced by test-winmsgbuf.c:62 (/build/screen-5.0.0/tests/test-winmsgbuf.c:62)
screen> >>>               /build/test-winmsgbuf-2a4e84.o:(main)
screen> >>> referenced by test-winmsgbuf.c:66 (/build/screen-5.0.0/tests/test-winmsgbuf.c:66)
screen> >>>               /build/test-winmsgbuf-2a4e84.o:(main)
screen> >>> referenced by test-winmsgbuf.c:67 (/build/screen-5.0.0/tests/test-winmsgbuf.c:67)
screen> >>>               /build/test-winmsgbuf-2a4e84.o:(main)
screen> >>> referenced 1 more times
screen> clang: error: linker command failed with exit code 1 (use -v to see invocation)
screen> make: *** [Makefile:77: tests/test-winmsgbuf] Error 1
```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.6.67, NixOS, 24.11 (Vicuna), 24.11.20241225.4005c3f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - nixpkgs: `/nix/store/smgkshm3r00a4rl7gw5ymgfqsd2k573l-source`

### Notify maintainers


---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/378386

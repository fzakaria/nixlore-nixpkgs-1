From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: nodejs on RISC-V (RV64GC)
Date: Fri, 17 Jan 2025 04:21:19 +0000
Message-ID: <374456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374456
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

1. Build `nodejs` on RISC-V (RV64GC) hardware

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

N/A as Hydra doesn't exist for riscv64-linux

### Relevant log output

```console
error: builder for '/nix/store/zlpqxy106pz6792aw0pxgnzayhj9d2l1-nodejs-22.11.0.drv' failed with exit code 2;
       last 25 log lines:
       > [1773/2053] CC obj/deps/brotli/c/enc/brotli.command.o
       > [1774/2053] CC obj/deps/brotli/c/enc/brotli.compound_dictionary.o
       > [1775/2053] CC obj/deps/brotli/c/enc/brotli.cluster.o
       > [1776/2053] CC obj/deps/brotli/c/enc/brotli.compress_fragment_two_pass.o
       > [1777/2053] CC obj/deps/brotli/c/enc/brotli.compress_fragment.o
       > [1778/2053] CC obj/deps/brotli/c/enc/brotli.dictionary_hash.o
       > [1779/2053] CC obj/deps/brotli/c/enc/brotli.encoder_dict.o
       > [1780/2053] CC obj/deps/brotli/c/enc/brotli.entropy_encode.o
       > [1781/2053] CC obj/deps/brotli/c/enc/brotli.fast_log.o
       > [1782/2053] CC obj/deps/brotli/c/enc/brotli.histogram.o
       > [1783/2053] CC obj/deps/brotli/c/enc/brotli.literal_cost.o
       > [1784/2053] CC obj/deps/brotli/c/enc/brotli.memory.o
       > [1785/2053] LINK mksnapshot
       > FAILED: mksnapshot
       > g++ -pthread -rdynamic -o mksnapshot -Wl,--start-group obj/deps/v8/src/snapshot/embedded/mksnapshot.embedded-empty.o obj/deps/v8/src/snapshot/embedded/mksnapshot.embp
       > /nix/store/v2z9mfvv9l2d1hpjmjhcpcfkd8xk3h1k-binutils-2.43.1/bin/ld: obj/tools/v8_gypfiles/../../deps/v8/src/api/v8_base_without_compiler.api.o: in function `v8::TryH:
       > api.cc:(.text._ZN2v829TryHandleWebAssemblyTrapPosixEiP9siginfo_tPv+0xe): undefined reference to `v8::internal::trap_handler::TryHandleSignal(int, siginfo_t*, void*)'
       > /nix/store/v2z9mfvv9l2d1hpjmjhcpcfkd8xk3h1k-binutils-2.43.1/bin/ld: obj/tools/v8_gypfiles/../../deps/v8/src/trap-handler/v8_base_without_compiler.handler-outside.o: :
       > handler-outside.cc:(.text._ZN2v88internal12trap_handler17EnableTrapHandlerEb+0x62): undefined reference to `v8::internal::trap_handler::RegisterDefaultTrapHandler()'
       > collect2: error: ld returned 1 exit status
       > [1786/2053] CC obj/deps/brotli/c/enc/brotli.encode.o
       > [1787/2053] CC obj/deps/brotli/c/enc/brotli.metablock.o
       > [1788/2053] CC obj/deps/brotli/c/enc/brotli.backward_references.o
       > ninja: build stopped: subcommand failed.
       > make: *** [Makefile:153: node] Error 1
```

### Additional context

_No response_

### System metadata

*This will take forever to build on riscv64-linux*

### Notify maintainers


---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

@aduh95

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/374456

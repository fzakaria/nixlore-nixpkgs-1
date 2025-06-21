From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: landrun (aarch64-linux)
Date: Sat, 21 Jun 2025 07:03:30 +0000
Message-ID: <418645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418645
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

# Commit SHA 08f22084e6085d19bcfb4be30d1ca76ecb96fe54 refers to today's `nixos-unstable`
$ nix build github:nixos/nixpkgs/08f22084e6085d19bcfb4be30d1ca76ecb96fe54#landrun


### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/300371750

### Relevant log output

```console
[SUCCESS] Test passed: Execute a file with --add-exec flag
[TEST] Running test: Execute a file with --add-exec and --ldd flag
[landrun:debug] 2025/06/20 08:26:40 Added executable path: /nix/store/6sb7gak61cwcg3p5grnhhyndi5hz935y-coreutils-9.7/bin/true
[landrun:debug] 2025/06/20 08:26:40 Added library paths: [/nix/store/jcisc79c6i44wsnldjb9kgwgggasc8mj-acl-2.3.2/lib/libacl.so.1 /nix/store/yhppvlxg46078474qcl6pyjwcx8zgk63-attr-2.5.2/lib/libattr.so.1 /nix/store/i0klha98p66m8ib5y9mhlgz7imxiappl-gmp-with-cxx-6.3.0/lib/libgmp.so.10 /nix/store/gydncjm02ww60x9gamkhfwj3f34g3g8m-glibc-2.40-66/lib/libc.so.6]
[landrun] 2025/06/20 08:26:40 Sandbox config: {ReadOnlyPaths:[] ReadWritePaths:[] ReadOnlyExecutablePaths:[/nix/store/6sb7gak61cwcg3p5grnhhyndi5hz935y-coreutils-9.7/bin/true /nix/store/jcisc79c6i44wsnldjb9kgwgggasc8mj-acl-2.3.2/lib/libacl.so.1 /nix/store/yhppvlxg46078474qcl6pyjwcx8zgk63-attr-2.5.2/lib/libattr.so.1 /nix/store/i0klha98p66m8ib5y9mhlgz7imxiappl-gmp-with-cxx-6.3.0/lib/libgmp.so.10 /nix/store/gydncjm02ww60x9gamkhfwj3f34g3g8m-glibc-2.40-66/lib/libc.so.6] ReadWriteExecutablePaths:[] BindTCPPorts:[] ConnectTCPPorts:[] BestEffort:false UnrestrictedFilesystem:false UnrestrictedNetwork:false}
[landrun:debug] 2025/06/20 08:26:40 Adding read-only executable path: /nix/store/6sb7gak61cwcg3p5grnhhyndi5hz935y-coreutils-9.7/bin/true
[landrun:debug] 2025/06/20 08:26:40 Adding read-only executable path: /nix/store/jcisc79c6i44wsnldjb9kgwgggasc8mj-acl-2.3.2/lib/libacl.so.1
[landrun:debug] 2025/06/20 08:26:40 Adding read-only executable path: /nix/store/yhppvlxg46078474qcl6pyjwcx8zgk63-attr-2.5.2/lib/libattr.so.1
[landrun:debug] 2025/06/20 08:26:40 Adding read-only executable path: /nix/store/i0klha98p66m8ib5y9mhlgz7imxiappl-gmp-with-cxx-6.3.0/lib/libgmp.so.10
[landrun:debug] 2025/06/20 08:26:40 Adding read-only executable path: /nix/store/gydncjm02ww60x9gamkhfwj3f34g3g8m-glibc-2.40-66/lib/libc.so.6
[landrun:debug] 2025/06/20 08:26:40 Applying Landlock restrictions
[landrun] 2025/06/20 08:26:40 Landlock restrictions applied successfully
[landrun] 2025/06/20 08:26:40 Executing: [/nix/store/6sb7gak61cwcg3p5grnhhyndi5hz935y-coreutils-9.7/bin/true]
[landrun:error] 2025/06/20 08:26:40 permission denied
[ERROR] Test failed: Execute a file with --add-exec and --ldd flag (expected exit 0, got 1)
```

### Additional context

It looks like the `--ldd` flag doesn't add `ld-linux-aarch64.so.1` (or `ld-linux-x86-64.so.2` on `x86_64-linux`) to the "library paths."

```
$ ldd /nix/store/s7cjsl5g5hdi4lfmb5qghghgni69ch1y-coreutils-full-9.7/bin/true
        linux-vdso.so.1 (0x0000ffff9830f000)
        libcrypto.so.3 => /nix/store/ffdmy5fhjr6m1gkb8mycyf3swakvygd1-openssl-3.4.1/lib/libcrypto.so.3 (0x0000ffff97d40000)
        libacl.so.1 => /nix/store/ccy32hi8wvjj1im3dbjld658rpvl226n-acl-2.3.2/lib/libacl.so.1 (0x0000ffff97d10000)
        libattr.so.1 => /nix/store/3fqsrmsjdpfpy6dyxymbg6r01f9y39ln-attr-2.5.2/lib/libattr.so.1 (0x0000ffff97ce0000)
        libgmp.so.10 => /nix/store/xmdlv9xmhyiqip377326ph94k1ipndz2-gmp-with-cxx-6.3.0/lib/libgmp.so.10 (0x0000ffff97c40000)
        libc.so.6 => /nix/store/7kpxf47mzykkdn39lcnhj9z9ngpihamf-glibc-2.40-66/lib/libc.so.6 (0x0000ffff97a60000)
        /nix/store/7kpxf47mzykkdn39lcnhj9z9ngpihamf-glibc-2.40-66/lib/ld-linux-aarch64.so.1 (0x0000ffff982c0000)
        libdl.so.2 => /nix/store/7kpxf47mzykkdn39lcnhj9z9ngpihamf-glibc-2.40-66/lib/libdl.so.2 (0x0000ffff97a30000)
        libpthread.so.0 => /nix/store/7kpxf47mzykkdn39lcnhj9z9ngpihamf-glibc-2.40-66/lib/libpthread.so.0 (0x0000ffff97a00000)

# Reproduced from failed test in Hydra, fails on my local system too
$ /nix/store/g1svxzv3kcabcj2ycdb2b66l1acllcnr-landrun-0.1.15/bin/landrun --log-level debug --add-exec --ldd /nix/store/s7cjsl5g5hdi4lfmb5qghghgni69ch1y-coreutils-full-9.7/bin/true
[landrun:debug] 2025/06/21 12:31:25 Added executable path: /nix/store/s7cjsl5g5hdi4lfmb5qghghgni69ch1y-coreutils-full-9.7/bin/true
[landrun:debug] 2025/06/21 12:31:25 Added library paths: [/nix/store/ffdmy5fhjr6m1gkb8mycyf3swakvygd1-openssl-3.4.1/lib/libcrypto.so.3 /nix/store/ccy32hi8wvjj1im3dbjld658rpvl226n-acl-2.3.2/lib/libacl.so.1 /nix/store/3fqsrmsjdpfpy6dyxymbg6r01f9y39ln-attr-2.5.2/lib/libattr.so.1 /nix/store/xmdlv9xmhyiqip377326ph94k1ipndz2-gmp-with-cxx-6.3.0/lib/libgmp.so.10 /nix/store/7kpxf47mzykkdn39lcnhj9z9ngpihamf-glibc-2.40-66/lib/libc.so.6 /nix/store/7kpxf47mzykkdn39lcnhj9z9ngpihamf-glibc-2.40-66/lib/libdl.so.2 /nix/store/7kpxf47mzykkdn39lcnhj9z9ngpihamf-glibc-2.40-66/lib/libpthread.so.0]
[landrun] 2025/06/21 12:31:25 Sandbox config: {ReadOnlyPaths:[] ReadWritePaths:[] ReadOnlyExecutablePaths:[/nix/store/s7cjsl5g5hdi4lfmb5qghghgni69ch1y-coreutils-full-9.7/bin/true /nix/store/ffdmy5fhjr6m1gkb8mycyf3swakvygd1-openssl-3.4.1/lib/libcrypto.so.3 /nix/store/ccy32hi8wvjj1im3dbjld658rpvl226n-acl-2.3.2/lib/libacl.so.1 /nix/store/3fqsrmsjdpfpy6dyxymbg6r01f9y39ln-attr-2.5.2/lib/libattr.so.1 /nix/store/xmdlv9xmhyiqip377326ph94k1ipndz2-gmp-with-cxx-6.3.0/lib/libgmp.so.10 /nix/store/7kpxf47mzykkdn39lcnhj9z9ngpihamf-glibc-2.40-66/lib/libc.so.6 /nix/store/7kpxf47mzykkdn39lcnhj9z9ngpihamf-glibc-2.40-66/lib/libdl.so.2 /nix/store/7kpxf47mzykkdn39lcnhj9z9ngpihamf-glibc-2.40-66/lib/libpthread.so.0] ReadWriteExecutablePaths:[] BindTCPPorts:[] ConnectTCPPorts:[] BestEffort:false UnrestrictedFilesystem:false UnrestrictedNetwork:false}
[landrun:debug] 2025/06/21 12:31:25 Adding read-only executable path: /nix/store/s7cjsl5g5hdi4lfmb5qghghgni69ch1y-coreutils-full-9.7/bin/true
[landrun:debug] 2025/06/21 12:31:25 Adding read-only executable path: /nix/store/ffdmy5fhjr6m1gkb8mycyf3swakvygd1-openssl-3.4.1/lib/libcrypto.so.3
[landrun:debug] 2025/06/21 12:31:25 Adding read-only executable path: /nix/store/ccy32hi8wvjj1im3dbjld658rpvl226n-acl-2.3.2/lib/libacl.so.1
[landrun:debug] 2025/06/21 12:31:25 Adding read-only executable path: /nix/store/3fqsrmsjdpfpy6dyxymbg6r01f9y39ln-attr-2.5.2/lib/libattr.so.1
[landrun:debug] 2025/06/21 12:31:25 Adding read-only executable path: /nix/store/xmdlv9xmhyiqip377326ph94k1ipndz2-gmp-with-cxx-6.3.0/lib/libgmp.so.10
[landrun:debug] 2025/06/21 12:31:25 Adding read-only executable path: /nix/store/7kpxf47mzykkdn39lcnhj9z9ngpihamf-glibc-2.40-66/lib/libc.so.6
[landrun:debug] 2025/06/21 12:31:25 Adding read-only executable path: /nix/store/7kpxf47mzykkdn39lcnhj9z9ngpihamf-glibc-2.40-66/lib/libdl.so.2
[landrun:debug] 2025/06/21 12:31:25 Adding read-only executable path: /nix/store/7kpxf47mzykkdn39lcnhj9z9ngpihamf-glibc-2.40-66/lib/libpthread.so.0
[landrun:debug] 2025/06/21 12:31:25 Applying Landlock restrictions
[landrun] 2025/06/21 12:31:25 Landlock restrictions applied successfully
[landrun] 2025/06/21 12:31:25 Executing: [/nix/store/s7cjsl5g5hdi4lfmb5qghghgni69ch1y-coreutils-full-9.7/bin/true]
[landrun:error] 2025/06/21 12:31:25 permission denied

# Now, add `ld-linux-aarch64.so.1` to read-only paths
$ /nix/store/g1svxzv3kcabcj2ycdb2b66l1acllcnr-landrun-0.1.15/bin/landrun --log-level debug --add-exec --ldd --rox /nix/store/7kpxf47mzykkdn39lcnhj9z9ngpihamf-glibc-2.40-66/lib/ld-linux-aarch64.so.1 /nix/store/s7cjsl5g5hdi4lfmb5qghghgni69ch1y-coreutils-full-9.7/bin/true
[landrun:debug] 2025/06/21 12:32:50 Added executable path: /nix/store/s7cjsl5g5hdi4lfmb5qghghgni69ch1y-coreutils-full-9.7/bin/true
[landrun:debug] 2025/06/21 12:32:50 Added library paths: [/nix/store/ffdmy5fhjr6m1gkb8mycyf3swakvygd1-openssl-3.4.1/lib/libcrypto.so.3 /nix/store/ccy32hi8wvjj1im3dbjld658rpvl226n-acl-2.3.2/lib/libacl.so.1 /nix/store/3fqsrmsjdpfpy6dyxymbg6r01f9y39ln-attr-2.5.2/lib/libattr.so.1 /nix/store/xmdlv9xmhyiqip377326ph94k1ipndz2-gmp-with-cxx-6.3.0/lib/libgmp.so.10 /nix/store/7kpxf47mzykkdn39lcnhj9z9ngpihamf-glibc-2.40-66/lib/libc.so.6 /nix/store/7kpxf47mzykkdn39lcnhj9z9ngpihamf-glibc-2.40-66/lib/libdl.so.2 /nix/store/7kpxf47mzykkdn39lcnhj9z9ngpihamf-glibc-2.40-66/lib/libpthread.so.0]
[landrun] 2025/06/21 12:32:50 Sandbox config: {ReadOnlyPaths:[/nix/store/7kpxf47mzykkdn39lcnhj9z9ngpihamf-glibc-2.40-66/lib/ld-linux-aarch64.so.1] ReadWritePaths:[] ReadOnlyExecutablePaths:[/nix/store/7kpxf47mzykkdn39lcnhj9z9ngpihamf-glibc-2.40-66/lib/ld-linux-aarch64.so.1 /nix/store/s7cjsl5g5hdi4lfmb5qghghgni69ch1y-coreutils-full-9.7/bin/true /nix/store/ffdmy5fhjr6m1gkb8mycyf3swakvygd1-openssl-3.4.1/lib/libcrypto.so.3 /nix/store/ccy32hi8wvjj1im3dbjld658rpvl226n-acl-2.3.2/lib/libacl.so.1 /nix/store/3fqsrmsjdpfpy6dyxymbg6r01f9y39ln-attr-2.5.2/lib/libattr.so.1 /nix/store/xmdlv9xmhyiqip377326ph94k1ipndz2-gmp-with-cxx-6.3.0/lib/libgmp.so.10 /nix/store/7kpxf47mzykkdn39lcnhj9z9ngpihamf-glibc-2.40-66/lib/libc.so.6 /nix/store/7kpxf47mzykkdn39lcnhj9z9ngpihamf-glibc-2.40-66/lib/libdl.so.2 /nix/store/7kpxf47mzykkdn39lcnhj9z9ngpihamf-glibc-2.40-66/lib/libpthread.so.0] ReadWriteExecutablePaths:[] BindTCPPorts:[] ConnectTCPPorts:[] BestEffort:false UnrestrictedFilesystem:false UnrestrictedNetwork:false}
[landrun:debug] 2025/06/21 12:32:50 Adding read-only executable path: /nix/store/7kpxf47mzykkdn39lcnhj9z9ngpihamf-glibc-2.40-66/lib/ld-linux-aarch64.so.1
[landrun:debug] 2025/06/21 12:32:50 Adding read-only executable path: /nix/store/s7cjsl5g5hdi4lfmb5qghghgni69ch1y-coreutils-full-9.7/bin/true
[landrun:debug] 2025/06/21 12:32:50 Adding read-only executable path: /nix/store/ffdmy5fhjr6m1gkb8mycyf3swakvygd1-openssl-3.4.1/lib/libcrypto.so.3
[landrun:debug] 2025/06/21 12:32:50 Adding read-only executable path: /nix/store/ccy32hi8wvjj1im3dbjld658rpvl226n-acl-2.3.2/lib/libacl.so.1
[landrun:debug] 2025/06/21 12:32:50 Adding read-only executable path: /nix/store/3fqsrmsjdpfpy6dyxymbg6r01f9y39ln-attr-2.5.2/lib/libattr.so.1
[landrun:debug] 2025/06/21 12:32:50 Adding read-only executable path: /nix/store/xmdlv9xmhyiqip377326ph94k1ipndz2-gmp-with-cxx-6.3.0/lib/libgmp.so.10
[landrun:debug] 2025/06/21 12:32:50 Adding read-only executable path: /nix/store/7kpxf47mzykkdn39lcnhj9z9ngpihamf-glibc-2.40-66/lib/libc.so.6
[landrun:debug] 2025/06/21 12:32:50 Adding read-only executable path: /nix/store/7kpxf47mzykkdn39lcnhj9z9ngpihamf-glibc-2.40-66/lib/libdl.so.2
[landrun:debug] 2025/06/21 12:32:50 Adding read-only executable path: /nix/store/7kpxf47mzykkdn39lcnhj9z9ngpihamf-glibc-2.40-66/lib/libpthread.so.0
[landrun:debug] 2025/06/21 12:32:50 Adding read-only path: /nix/store/7kpxf47mzykkdn39lcnhj9z9ngpihamf-glibc-2.40-66/lib/ld-linux-aarch64.so.1
[landrun:debug] 2025/06/21 12:32:50 Applying Landlock restrictions
[landrun] 2025/06/21 12:32:50 Landlock restrictions applied successfully
[landrun] 2025/06/21 12:32:50 Executing: [/nix/store/s7cjsl5g5hdi4lfmb5qghghgni69ch1y-coreutils-full-9.7/bin/true]
```

### System metadata

$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-linux"`
 - host os: `Linux 6.15.2, NixOS, 25.11 (Xantusia), 25.11.20250613.ee930f9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/xnr2xjs0clkhlhqfc3vqcmhnnwdk3c5p-source`

### Notify maintainers

cc: @FliegendeWurst 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/418645

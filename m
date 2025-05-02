From: "bassforce86" <bassforce86@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: llvm-19.1.7: fails to build on aarch64-darwin - unexpected passing tests
Date: Fri, 02 May 2025 09:30:52 +0000
Message-ID: <403588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/403588
X-GitHub-Login: bassforce86
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

This works fine when trying to build llvm_19, but trying to switch on the new (at the time of writing) nixpkgs-unstable tries to build the llvm src which fails with the below log output.

 - nixpkgs-unstable rev: `b5dd9efc912ecabeafa4f082d31e19cb1c74266c`
 - nixpkgs-unstable nar: `sha256-UNO+MbVHLl4AkVWYqekk72/gqFNSLYNkBgto7h+7P3U=`

### Steps to reproduce

Apologies, I am unsure exactly how to reproduce this as it does not seem to be tied to the existing built package (llvm_19), as building that works fine. 

tested with `nix build github:nixos/nixpkgs/nixpkgs-unstable#llvm_19` - works fine 🤷‍♂ 



### Expected behaviour

llvm-19.1.7 should build successfully

### Screenshots

_No response_

### Relevant log output

```console
--

********************
********************
Unexpectedly Passed Tests (2):
  LLVM :: tools/llvm-ar/extract.test
  LLVM :: tools/llvm-ar/print.test


Testing Time: 1044.40s

Total Discovered Tests: 61827
  Skipped            :    32 (0.05%)
  Unsupported        :  2546 (4.12%)
  Passed             : 59071 (95.54%)
  Expectedly Failed  :   176 (0.28%)
  Unexpectedly Passed:     2 (0.00%)
FAILED: CMakeFiles/check-all /tmp/nix-build-llvm-19.1.7.drv-0/llvm-src-19.1.7/llvm/build/CMakeFiles/check-all
cd /tmp/nix-build-llvm-19.1.7.drv-0/llvm-src-19.1.7/llvm/build && /nix/store/l7gbns8f4ycdy7g81n3l6y0i4g43i5w8-python3-3.12.9-env/bin/python3.12 /tmp/nix-build-llvm-19.1.7.drv-0/llvm-src-19.1.7/llvm/build/./bin/llvm-lit -svj14 --no-progress-bar --param polly_site_config=/tmp/>
ninja: build stopped: subcommand failed.
error: 1 dependencies of derivation '/nix/store/wi8rwmg5bgi3c70c81s9hc6mzkn9ns4g-apple-sdk-11.3.drv' failed to build
error: 1 dependencies of derivation '/nix/store/wascmwqbg3rzpzdlzzdm766swnkyk7jl-apple-sdk-15.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/lr7lvzg2byaian8pbgyrj43la2wbhwkv-cctools-1010.6.drv' failed to build
error: 1 dependencies of derivation '/nix/store/c5xyn295wmjp86z78664bdlk3zjjh3qm-cctools-binutils-darwin-1010.6.drv' failed to build
error: 1 dependencies of derivation '/nix/store/fxwxdf44ihj64hn24grikpkizrb7j20x-clang-19.1.7.drv' failed to build
error: 1 dependencies of derivation '/nix/store/q163qzqpf57q4gqyaq49il93gyi3rv86-openmp-19.1.7.drv' failed to build
error: 1 dependencies of derivation '/nix/store/g7gbgr4vxlyzbddgm541bns2hx4wvywr-python3-3.12.9.drv' failed to build
error: 1 dependencies of derivation '/nix/store/xrf9dk8936qzs1nznsm2gm3mcy0dn6gr-python3-3.12.9.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ax99s24ahp9nlxx4bwwlv4c11j9x83q3-rustc-1.86.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/4mdzp91vadjjxqqd6r3cv1p1r0icxa0n-stdenv-darwin.drv' failed to build
error: 1 dependencies of derivation '/nix/store/685xfj5w060xwj3549gv9xyrirvv5zh6-stdenv-darwin.drv' failed to build
error: 1 dependencies of derivation '/nix/store/rp0g4jk88fmvpxs2zxbzblhzwx8ixnyk-stdenv-darwin.drv' failed to build
error: 1 dependencies of derivation '/nix/store/wd9x4ngqrr18yhb8fd6ns10nr3qnp5k8-darwin-system-25.05.760a11c.drv' failed to build
```

### Additional context

I can add the full log trace if there's further information required - but this seems the most pertinent section.

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.4.0, macOS 15.4.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.28.2`
 - nixpkgs: `/nix/store/bhiwv7346m46p0xir6wk8xiz9k5gvj76-source`

### Are you using nix-darwin?

Yes, I am using nix-darwin.

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/403588

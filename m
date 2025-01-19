From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pkgsLLVM.gfortran
Date: Sun, 19 Jan 2025 03:40:06 +0000
Message-ID: <374950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374950
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

1. Build `pkgsLLVM.gfortran`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

N/A as pkgsLLVM isn't built in Hydra

### Relevant log output

```console
configure: error: in '/build/build/libcody':
configure: error: C++ compiler cannot create executables
See `config.log` for more details
```

### Additional context

In config.log for `libcody`:
```
configure:2123: $? = 1
configure:2143: checking whether the C++ compiler works
configure:2165:  /build/build/./prev-gcc/xg++ -B/build/build/./prev-gcc/ -B/nix/store/4w0vmrd8y7vmdrgc5awi0zgqy72rvfd3-aarch64-unknown-linux-gnu-gfortran-14-20241116/aarch64-unknown-linux-gnu/bin/ -nostdinc++ -B/build/build/prev-aarch64-unknown-linux-gnu/libstdc++-v3/src/.libs -B/build/build/prev-aarch64-unknown-linux-gnu/libstdc++-v3/libsupc++/.libs  -I/build/build/prev-aarch64-unknown-linux-gnu/libstdc++-v3/include/aarch64-unknown-linux-gnu  -I/build/build/prev-aarch64-unknown-linux-gnu/libstdc++-v3/include  -I/build/gcc-14-20241116/libstdc++-v3/libsupc++ -L/build/build/prev-aarch64-unknown-linux-gnu/libstdc++-v3/src/.libs -L/build/build/prev-aarch64-unknown-linux-gnu/libstdc++-v3/libsupc++/.libs -g -O2 -fno-checking -gtoggle  -static-libstdc++ -static-libgcc  conftest.cpp  >&5
aarch64-unknown-linux-gnu-ld: error: cannot open crt1.o: No such file or directory
aarch64-unknown-linux-gnu-ld: error: cannot open crti.o: No such file or directory
aarch64-unknown-linux-gnu-ld: error: cannot open crtn.o: No such file or directory
collect2: error: ld returned 1 exit status
configure:2169: $? = 1
configure:2207: result: no
```

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.6.67, NixOS, 24.11 (Vicuna), 24.11.20241225.4005c3f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - nixpkgs: `/nix/store/smgkshm3r00a4rl7gw5ymgfqsd2k573l-source`

### Notify maintainers

@Synthetica9 @vcunat @Ericson2314 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/374950

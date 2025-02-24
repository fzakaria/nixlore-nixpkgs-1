From: "x123" <x123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: openttd
Date: Mon, 24 Feb 2025 10:45:07 +0000
Message-ID: <384732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/384732
X-GitHub-Login: x123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

openttd 14.1 fails to build in 25.05 unstable. reproducible in hydra.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/290760688

### Relevant log output

```console
error: builder for '/nix/store/0a2py3yb2fvvr4fbbqag3ap0bqazw24y-openttd-14.1.drv' failed with exit code 2;
       last 25 log lines:
       > [ 99%] Built target openttd_lib
       > [ 99%] Building CXX object CMakeFiles/openttd_test.dir/src/tests/landscape_partial_pixel_z.cpp.o
       > [ 99%] Building CXX object CMakeFiles/openttd.dir/src/os/unix/unix_main.cpp.o
       > [100%] Building CXX object CMakeFiles/openttd_test.dir/src/tests/math_func.cpp.o
       > [100%] Building CXX object CMakeFiles/openttd_test.dir/src/tests/bitmath_func.cpp.o
       > [100%] Building CXX object CMakeFiles/openttd_test.dir/src/tests/strings_func.cpp.o
       > [100%] Building CXX object CMakeFiles/openttd_test.dir/src/tests/string_func.cpp.o
       > [100%] Building CXX object CMakeFiles/openttd_test.dir/src/tests/test_script_admin.cpp.o
       > [100%] Building CXX object CMakeFiles/openttd_test.dir/src/tests/test_window_desc.cpp.o
       > [100%] Building CXX object CMakeFiles/openttd_test.dir/src/tests/mock_spritecache.cpp.o
       > [100%] Building CXX object CMakeFiles/openttd_test.dir/src/tests/test_main.cpp.o
       > [100%] Linking CXX executable openttd
       > /nix/store/9g4gsby96w4cx1i338kplaap0x37apdf-binutils-2.43.1/bin/ld: CMakeFiles/openttd_lib.dir/src/survey.cpp.o: undefined reference to symbol 'u_versionToString_76'
       > /nix/store/9g4gsby96w4cx1i338kplaap0x37apdf-binutils-2.43.1/bin/ld: /nix/store/jbnm36wq89c7iws6xx6xvv75h0drv48x-icu4c-76.1/lib/libicuuc.so.76: error adding symbols: DSO missing from command line
       > collect2: error: ld returned 1 exit status
       > make[2]: *** [CMakeFiles/openttd.dir/build.make:1019: openttd] Error 1
       > make[1]: *** [CMakeFiles/Makefile2:1480: CMakeFiles/openttd.dir/all] Error 2
       > make[1]: *** Waiting for unfinished jobs....
       > [100%] Linking CXX executable openttd_test
       > /nix/store/9g4gsby96w4cx1i338kplaap0x37apdf-binutils-2.43.1/bin/ld: CMakeFiles/openttd_lib.dir/src/survey.cpp.o: undefined reference to symbol 'u_versionToString_76'
       > /nix/store/9g4gsby96w4cx1i338kplaap0x37apdf-binutils-2.43.1/bin/ld: /nix/store/jbnm36wq89c7iws6xx6xvv75h0drv48x-icu4c-76.1/lib/libicuuc.so.76: error adding symbols: DSO missing from command line
       > collect2: error: ld returned 1 exit status
       > make[2]: *** [CMakeFiles/openttd_test.dir/build.make:1147: openttd_test] Error 1
       > make[1]: *** [CMakeFiles/Makefile2:1520: CMakeFiles/openttd_test.dir/all] Error 2
       > make: *** [Makefile:166: all] Error 2
       For full logs, run 'nix log /nix/store/0a2py3yb2fvvr4fbbqag3ap0bqazw24y-openttd-14.1.drv'.
error (ignored): error: cannot unlink '"/tmp/nix-build-nccl-2.21.5-1.drv-0/build"': Directory not empty
error: 1 dependencies of derivation '/nix/store/ipmwgqrcw5mi6zsz6q115iy9hhyssa9c-home-manager-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/crvraq57798yjnk0pv2y5xxwwlix31fi-home-manager-generation.drv' failed to build
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.2, NixOS, 25.05 (Warbler), 25.05.20250221.32fb99b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"home-manager-23.05.tar.gz, nixos, sops-nix"`
 - channels(x): `""`
 - nixpkgs: `/nix/store/qc7n2v5yl42m2wq59f59ly6igiwljh11-source`

### Notify maintainers

@jcumming @fpletz not sure if https://github.com/NixOS/nixpkgs/pull/384511 will fix this issue, but didn't see any other open issue, so I'm just opening it for tracking until it's confirmed fixed, if you'd prefer for me to close it just let me know.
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
GitHub: https://github.com/NixOS/nixpkgs/issues/384732

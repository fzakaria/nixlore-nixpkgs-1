From: "axman6" <axman6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pkgsStatic.python3 (aarch64-darwin)
Date: Thu, 27 Feb 2025 23:34:15 +0000
Message-ID: <385670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385670
X-GitHub-Login: axman6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

`nix-build -A pkgsStatic.python3` on `aarch64-darwin`.  Python's configure script believes that C compiler doesn't work.


### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output

```console
$ nix log /nix/store/anxhi5v716wbkzhb8zlzdmzay1dp1m0d-python3-static-aarch64-apple-darwin-3.12.9.drv
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/qs2mgbhxmvqwh5b8n14jc01z7a5yblw7-Python-3.12.9.tar.xz
source root is Python-3.12.9
setting SOURCE_DATE_EPOCH to timestamp 1738679918 of file "Python-3.12.9/pyconfig.h.in"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/s5myj3ybdn7wrsfpydj48mm24vnvw6bc-no-ldconfig.patch
patching file Lib/ctypes/util.py
Hunk #1 succeeded at 271 (offset 3 lines).
applying patch /nix/store/r112dk8w7zvdjipki58ch00m825li7fq-virtualenv-permissions.patch
patching file Lib/venv/__init__.py
Hunk #1 succeeded at 509 with fuzz 2 (offset 130 lines).
applying patch /nix/store/lpfs02z2i2hamz9f50p4bz6v0fs0600j-mimetypes.patch
patching file Lib/mimetypes.py
Hunk #1 succeeded at 46 (offset 6 lines).
applying patch /nix/store/7f26mgj9vx5izbkbfirkd4m0dyxlrkvv-platform-triplet-detection.patch
patching file configure.ac
Hunk #1 succeeded at 941 (offset 5 lines).
Hunk #2 succeeded at 1174 (offset 5 lines).
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Updating Autotools / GNU config script to a newer upstream version: ./config.sub
Updating Autotools / GNU config script to a newer upstream version: ./config.guess
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
patching script interpreter paths in ./configure
./configure: interpreter directive changed from "#! /bin/sh" to "/nix/store/r6hp1dz7lhg07z4qq9db91xf532f7xk8-bash-5.2p37/bin/sh"
configure flags: --prefix=/nix/store/9036xqkb0f807srpi621y6s3gi7jbnsy-python3-static-aarch64-apple-darwin-3.12.9 --without-ensurepip --with-system-expat --with-system-libmpdec --with-openssl=/nix/store/fiv6j8xf2h5yipad44sf83f8szp33jfh-openssl-static-aarch64-apple-darwin-3.4.1-dev --with-tzpath=/nix/store/z4qqs6z428jqngw40wckygilw1nndgkb-tzdata-static-aarch64-apple-darwin-2025a/share/zoneinfo --with-lto --enable-loadable-sqlite-extensions CFLAGS=-I/nix/store/5m03mb1dmbr2909gpg59kd1nc8kaci30-libxcrypt-static-aarch64-apple-darwin-4.4.38/include LIBS=-L/nix/store/5m03mb1dmbr2909gpg59kd1nc8kaci30-libxcrypt-static-aarch64-apple-darwin-4.4.38/lib ac_cv_buggy_getaddrinfo=no ac_cv_little_endian_double=yes ac_cv_big_endian_double=no ac_cv_mixed_endian_double=no ac_cv_x87_double_rounding=yes ac_cv_tanh_preserves_zero_sign=yes ac_cv_posix_semaphores_enabled=yes ac_cv_broken_sem_getvalue=no ac_cv_wchar_t_signed=yes ac_cv_rshift_extends_sign=yes ac_cv_broken_nice=no ac_cv_broken_poll=no ac_cv_working_tzset=yes ac_cv_have_long_long_format=yes ac_cv_have_size_t_format=yes ac_cv_computed_gotos=yes ac_cv_file__dev_ptmx=yes ac_cv_file__dev_ptc=yes --with-build-python=/nix/store/ly3dnnzx9xxbyrar6psqii30ybp4g6c0-python3-3.12.9/bin/python3.12 LDFLAGS=-static MODULE_BUILDTYPE=static --enable-static --disable-shared --build=aarch64-apple-darwin --host=aarch64-apple-darwin
configure: WARNING: unrecognized options: --enable-static
checking build system type... aarch64-apple-darwin
checking host system type... aarch64-apple-darwin
checking for --with-build-python... /nix/store/ly3dnnzx9xxbyrar6psqii30ybp4g6c0-python3-3.12.9/bin/python3.12
checking for Python interpreter freezing... /nix/store/ly3dnnzx9xxbyrar6psqii30ybp4g6c0-python3-3.12.9/bin/python3.12
checking for python3.12... (cached) /nix/store/ly3dnnzx9xxbyrar6psqii30ybp4g6c0-python3-3.12.9/bin/python3.12
checking Python for regen version... Python 3.12.9
checking for aarch64-apple-darwin-pkg-config... no
checking for pkg-config... no
checking for --enable-universalsdk... no
checking for --with-universal-archs... no
checking MACHDEP... "darwin"
checking for xcrun... yes
checking macOS SDKROOT... /nix/store/fza80sfvfzpvzq0qqihp5p1p3xw1al4x-apple-sdk-static-11.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk
checking for aarch64-apple-darwin-gcc... aarch64-apple-darwin-clang
checking whether the C compiler works... no
configure: error: in `/private/tmp/nix-build-python3-static-aarch64-apple-darwin-3.12.9.drv-0/Python-3.12.9':
configure: error: C compiler cannot create executables
See `config.log' for more details
```

### Additional context

https://github.com/NixOS/nixpkgs/issues/325302 references some similar issues which are apparently fixed - the build log has expired so I can't tell how relevant it is.

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.3.0, macOS 15.3.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `""`
 - nixpkgs: `/Users/axman/.nix-defexpr/channels/nixpkgs`

### Notify maintainers

@mweinelt @natsukium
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
GitHub: https://github.com/NixOS/nixpkgs/issues/385670

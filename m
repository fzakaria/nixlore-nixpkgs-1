From: "cilki" <cilki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: libselinux
Date: Thu, 15 May 2025 12:22:04 +0000
Message-ID: <407341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/407341
X-GitHub-Login: cilki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

```nix
  boot = {
    extraModprobeConfig = "options binfmt_misc allow_mask=0";
    binfmt.emulatedSystems = [ "aarch64-linux" "armv6l-linux" "armv7l-linux" ];
    binfmt.preferStaticEmulators = true;
  };
```

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output

```console
matchpathcon.c:270:47: error: '__ino_t' undeclared here (not in a function); did you mean 'ino_t'?
  270 | static_assert(sizeof(unsigned long) == sizeof(__ino_t), "inode size mismatch");
      |                                               ^~~~~~~
      |                                               ino_t
matchpathcon.c:270:15: error: expression in static assertion is not an integer
  270 | static_assert(sizeof(unsigned long) == sizeof(__ino_t), "inode size mismatch");
      |               ^~~~~~
In file included from matchpathcon.c:1:
matchpathcon.c:271:1: error: static assertion failed: "inode size mismatch"
  271 | static_assert(sizeof(unsigned long) == sizeof(uint32_t), "inode size mismatch");
      | ^~~~~~~~~~~~~
matchpathcon.c:272:39: error: 'ino64_t' undeclared here (not in a function); did you mean 'int64_t'?
  272 | static_assert(sizeof(ino_t) == sizeof(ino64_t), "inode size mismatch");
      |                                       ^~~~~~~
      |                                       int64_t
matchpathcon.c:272:15: error: expression in static assertion is not an integer
  272 | static_assert(sizeof(ino_t) == sizeof(ino64_t), "inode size mismatch");
      |               ^~~~~~
matchpathcon.c:273:15: error: expression in static assertion is not an integer
  273 | static_assert(sizeof(ino64_t) == sizeof(uint64_t), "inode size mismatch");
      |               ^~~~~~
make[1]: *** [Makefile:181: matchpathcon.o] Error 1
make[1]: Leaving directory '/build/libselinux-3.8.1/src'
make: *** [Makefile:54: all] Error 1
error: builder for '/nix/store/da1sy5l9wsf12przshp83axc9h4jj1qk-libselinux-static-x86_64-unknown-linux-musl-3.8.1.drv' failed with exit code 2
error: 1 dependencies of derivation '/nix/store/f4y4l779n4fp5f6yfpibj85y4j29lsjq-glib-static-x86_64-unknown-linux-musl-2.82.5.drv' failed to build
error: 1 dependencies of derivation '/nix/store/5pywdad5g9i24y3wcc15gwjnzdpmn4ni-qemu-user-static-x86_64-unknown-linux-musl-9.2.3.drv' failed to build
error: 1 dependencies of derivation '/nix/store/n1jkxpsl1fybs4cs231p7v6d4z006623-X-Restart-Triggers-systemd-binfmt.drv' failed to build
error: 1 dependencies of derivation '/nix/store/5wb6704bqhxa2p3ixmsnf7gbclyvmrbp-nix.conf.drv' failed to build
error: 1 dependencies of derivation '/nix/store/hcicd6lhr41racsbjjsppan96kgmd3fs-nixos-tmpfiles.d.drv' failed to build
error: 1 dependencies of derivation '/nix/store/09065hn7cplw8wb59n42xx4dpqyd7my2-etc.drv' failed to build
```

### Additional context

_No response_

### System metadata

❯ nix-shell -p nix-info --run "nix-info -m"                                                                                                                                                                                                                                                                                                                                                                                                                                                                           2m3s
 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.5, NixOS, 25.05 (Warbler), 25.05pre793418.7a2622e2c0db`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixos, nixpkgs"`
 - nixpkgs: `/nix/store/3g6wk26mlpsxqmin7fng91nnlkq6nsy1-nixos/nixos`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/407341

From: "Reboot-Codes" <Reboot-Codes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: ceph
Date: Tue, 13 May 2025 17:16:38 +0000
Message-ID: <406800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/406800
X-GitHub-Login: Reboot-Codes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

Build ceph v19.2.2 as a dependency of qemu using nixpkgs rev d89fc19e

### Can Hydra reproduce this build failure?

Hydra is currently rebuilding this package.

### Link to Hydra build job

https://hydra.nixos.org/build/297062161

### Relevant log output

```console
ceph> [ 91%] Linking CXX executable ../../../bin/rbd
ceph> [ 91%] Built target rbd
ceph> /nix/store/dc6bahp3f5af2rxz3pal9m3kp4vx4rpy-gcc-wrapper-14.2.1.20250322/bin/gcc -shared -L/build/ceph-19.2.2/build/lib -iquote/build/ceph-19.2.2/src/include -w -Dvoid0=dead_function(void) -D__Pyx_check_single_interpreter(ARG)=ARG##0 /build/ceph-19.2.2/build/lib/cython_modules/temp.linux-x86_64-cpython-311/build/ceph-19.2.2/build/src/pybind/rbd/rbd.o -L/nix/store/lkvgy99khwrf1zhvr27y1y61fcdaa9n9-python3-3.11.12/lib -L/nix/store/lkvgy99khwrf1zhvr27y1y61fcdaa9n9-python3-3.11.12/lib/python3.11/config-3.11-x86_64-linux-gnu -L/nix/store/lkvgy99khwrf1zhvr27y1y61fcdaa9n9-python3-3.11.12/lib -lrados -lrbd -ldl -lm -o /build/ceph-19.2.2/build/lib/cython_modules/lib.3/rbd.cpython-311-x86_64-linux-gnu.so -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.7.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.4.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-util-linux-minimal-2.41-lib/lib -L/nix/store/8q0sgpqv4km05yfxw00silpvbizjbqdj-libxcrypt-4.4.38/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpdecimal-4.0.0/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.5/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-3.4.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.48.0/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.8.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.3.1/lib -L/nix/store/x5w27khq3ypmfr2jf8jmamh2rbmxd2jf-tzdata-2025b/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.25-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.2p13/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.7.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.4.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-util-linux-minimal-2.41-lib/lib -L/nix/store/8q0sgpqv4km05yfxw00silpvbizjbqdj-libxcrypt-4.4.38/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpdecimal-4.0.0/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.5/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-3.4.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.48.0/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.8.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.3.1/lib -L/nix/store/x5w27khq3ypmfr2jf8jmamh2rbmxd2jf-tzdata-2025b/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.25-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.2p13/lib -L/nix/store/8q0sgpqv4km05yfxw00silpvbizjbqdj-libxcrypt-4.4.38/lib
ceph> [ 91%] Built target cython_rbd
ceph> make: *** [Makefile:146: all] Error 2
error: builder for '/nix/store/bc8b5vik9l7ajkph1m85x5wnrcnyqc1n-ceph-19.2.2.drv' failed with exit code 2
error: 1 dependencies of derivation '/nix/store/afhsmhz285dyc1271m93wnscc0way7mb-qemu-9.2.3.drv' failed to build
error: 1 dependencies of derivation '/nix/store/fcwsk7zf4czwym9nh41f8n9xd392lpj2-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/2fsqd3dg8zm5hi53g2nd44s54w54d4f2-nixos-system-custom-odin-nixos-25.05.20250510.d89fc19.drv' failed to build
```

### Additional context

Happy to try to improve nixpkgs if we can, was doing a routine update of my flake's sources and happened upon this build error when switching to the new configuration. Seems to have a default hash used for some linked deps?

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.0-zen1, NixOS, 25.05 (Warbler), 25.05.20250406.063dece`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.13`
 - nixpkgs: `/nix/store/1xq1i0sygpz909157jdgg8jijvbjpvrg-source`



### Notify maintainers

@adevress @alexanderkjeldaas @johanot @krav @nh2 @benaryorg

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
GitHub: https://github.com/NixOS/nixpkgs/issues/406800

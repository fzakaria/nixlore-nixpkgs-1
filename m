From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: cross-compiled glibc-nolibgcc-armv7l-unknown-linux-gnueabihf (on staging)
Date: Tue, 03 Jun 2025 14:34:31 +0000
Message-ID: <413620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413620
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

Current staging branch, bisected to either c3afdec4e8cce6ddbaf88d3d1bff1da05aa27dd3 or the preceding commit da136a6f422dce5221c92597263ac58e5be7bba8 (final bisect pending).

### Steps to reproduce

From `x86_64-linux`: `nix-build -A pkgsCross.armv7l-hf-multiplatform.glibc`, on c3afdec4e8cce6ddbaf88d3d1bff1da05aa27dd3.

### Can Hydra reproduce this build failure?

I don't think Hydra does `armv7l-hf-multiplatform`?

### Link to Hydra build job

_No response_

### Relevant log output

```console
error: builder for '/nix/store/z7ncbxd9fqqv8zvqkyl4r7c8w5g892pj-glibc-nolibgcc-armv7l-unknown-linux-gnueabihf-2.40-66.drv' failed with exit code 1;
       last 25 log lines:
       > patching file malloc/Makefile
       > Hunk #1 succeeded at 359 (offset 47 lines).
       > patching file malloc/memusage.sh
       > patching file timezone/Makefile
       > Hunk #1 succeeded at 139 (offset 7 lines).
       > applying patch /nix/store/sj0qllprnrmk1cqnnk57vvn2cqgjynbx-reenable_DT_HASH.patch
       > patching file Makeconfig
       > Hunk #1 succeeded at 380 (offset 2 lines).
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Updating Autotools / GNU config script to a newer upstream version: ./scripts/config.sub
       > Updating Autotools / GNU config script to a newer upstream version: ./scripts/config.guess
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Updating Autotools / GNU config script to a newer upstream version: ./scripts/config.sub
       > Updating Autotools / GNU config script to a newer upstream version: ./scripts/config.guess
       > Running phase: configurePhase
       > patching script interpreter paths in /build/build/../glibc-2.40/configure
       > /build/build/../glibc-2.40/configure: interpreter directive changed from "#! /bin/sh" to "/nix/store/vpx39w4qkbdsi3kyyrnz8dh8pxh4pxib-bash-5.2p37/bin/sh"
       > configure flags: --disable-static --prefix=/nix/store/l4ag7sv8g17cpad0593q6wifrfq5vx9l-glibc-nolibgcc-armv7l-unknown-linux-gnueabihf-2.40-66 --bindir=/nix/store/bv659dbr98yx7kcfs5d6hxs3a93fkhxc-glibc-nolibgcc-armv7l-unknown-linux-gnueabihf-2.40-66-bin/bin --sbindir=/nix/store/bv659dbr98yx7kcfs5d6hxs3a93fkhxc-glibc-nolibgcc-armv7l-unknown-linux-gnueabihf-2.40-66-bin/sbin --includedir=/nix/store/wgkjhvn4mab4y19ycpzqmayn0ywsjjjd-glibc-nolibgcc-armv7l-unknown-linux-gnueabihf-2.40-66-dev/include --mandir=/nix/store/bv659dbr98yx7kcfs5d6hxs3a93fkhxc-glibc-nolibgcc-armv7l-unknown-linux-gnueabihf-2.40-66-bin/share/man --infodir=/nix/store/bv659dbr98yx7kcfs5d6hxs3a93fkhxc-glibc-nolibgcc-armv7l-unknown-linux-gnueabihf-2.40-66-bin/share/info --docdir=/nix/store/l4ag7sv8g17cpad0593q6wifrfq5vx9l-glibc-nolibgcc-armv7l-unknown-linux-gnueabihf-2.40-66/share/doc/glibc --libdir=/nix/store/l4ag7sv8g17cpad0593q6wifrfq5vx9l-glibc-nolibgcc-armv7l-unknown-linux-gnueabihf-2.40-66/lib --libexecdir=/nix/store/l4ag7sv8g17cpad0593q6wifrfq5vx9l-glibc-nolibgcc-armv7l-unknown-linux-gnueabihf-2.40-66/libexec --localedir=/nix/store/l4ag7sv8g17cpad0593q6wifrfq5vx9l-glibc-nolibgcc-armv7l-unknown-linux-gnueabihf-2.40-66/share/locale -C --enable-add-ons --sysconfdir=/etc --enable-stack-protector=strong --enable-bind-now --with-headers=/nix/store/w26ahqb0dsqq2209b376jm92ad7p072l-linux-headers-6.12.7/include --disable-profile --enable-fortify-source --enable-kernel=3.10.0 --without-fp --with-__thread --build=x86_64-unknown-linux-gnu --host=armv7l-unknown-linux-gnueabihf
       > configure: loading cache config.cache
       > checking build system type... x86_64-unknown-linux-gnu
       > checking host system type... armv7l-unknown-linux-gnueabihf
       > checking for armv7l-unknown-linux-gnueabihf-gcc... armv7l-unknown-linux-gnueabihf-gcc
       > checking for suffix of object files... configure: error: in '/build/build':
       > configure: error: cannot compute suffix of object files: cannot compile
       > See 'config.log' for more details
       For full logs, run:
         nix log /nix/store/z7ncbxd9fqqv8zvqkyl4r7c8w5g892pj-glibc-nolibgcc-armv7l-unknown-linux-gnueabihf-2.40-66.drv
error: 1 dependencies of derivation '/nix/store/js4j9m1fbmqh92avdg13aknll6mn88wx-libgcc-armv7l-unknown-linux-gnueabihf-14.3.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/zsi08dhwd89nkx89v7w7qkkl5jgxgggf-glibc-armv7l-unknown-linux-gnueabihf-2.40-66.drv' failed to build
```

### Additional context

If the older of the two commits is the culprit, https://github.com/NixOS/nixpkgs/pull/400734 may be related.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.6, NixOS, 25.11 (Xantusia), 25.11.20250524.e95998e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(frijters): `""`
 - channels(root): `""`
 - nixpkgs: `/nix/store/92s4wjiyfkbmkgza5m92fiss4inzgm8q-source`


### Notify maintainers

@alyssais as the one who merged both possible commits.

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
GitHub: https://github.com/NixOS/nixpkgs/issues/413620

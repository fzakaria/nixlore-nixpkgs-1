From: "lomenzel" <lomenzel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: rhash
Date: Sat, 15 Mar 2025 12:04:20 +0000
Message-ID: <390116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/390116
X-GitHub-Login: lomenzel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

on an armv7l device run `nix run github:NixOS/nixpkgs/nixos-unstable#rhash`
i use a remote builder emulating the architecture with [boot.binfmt.emulatedSystems](https://search.nixos.org/options?channel=24.11&from=0&size=50&sort=relevance&type=packages&query=binfmt.emulate)

### Can Hydra reproduce this build failure?

hydra does not build armv7l-linux packages, right?

### Relevant log output

```console
minive:~$ nix run github:NixOS/nixpkgs/nixos-unstable#rhash --max-jobs 0
error: build of '/nix/store/jbngkgfccs3s8474d14pm77r2ykalphz-rhash-1.4.4.drv' on 'ssh-ng://remotebuild@menzel.lol' failed: builder for '/nix/store/jbngkgfccs3s8474d14pm77r2ykalphz-rhash-1.4.4.drv' failed with exit code 2;
       last 25 log lines:
       > regexp:  /^a/b.data *OK/
       > Failed Subtest #2
       > obtained: ""
       > regexp:  /^check/a.b.data *OK/
       > Ok
       > 18. test wrong sums detection:  Ok
       > 19. test missig files:          Ok
       > 20. test unverified files:      Failed
       > obtained: "test-empty.file@"
       > regexp:  /^test-empty.file@d.a.txt@$/
       > 21. test update:                Ok
       > 22. test *accept options:       Failed Subtest #1
       > obtained: ""
       > expected: "00000000  test_dir/a/file.bin"
       > Failed Subtest #2
       > obtained: ""
       > expected: "00000000  test_dir\a\file.txt"
       > Failed Subtest #3
       > obtained: ""
       > regexp:  /( Verifying test_dir.a.file\.bin )/
       > 23. test ignoring of log files: Ok
       > 24. test creating torrent file: Ok
       > 25. test exit code:             Ok
       > Failed 6 checks
       > make: *** [Makefile:138: test-full] Error 1
       For full logs, run 'nix log /nix/store/jbngkgfccs3s8474d14pm77r2ykalphz-rhash-1.4.4.drv'.
error: builder for '/nix/store/jbngkgfccs3s8474d14pm77r2ykalphz-rhash-1.4.4.drv' failed with exit code 1
minive:~$
```

### Additional context

built on a device emulating armv7l-linux architecture because the device i want to use it on (samsung gt-i9195i) does not have enough resources to compile by itself. here's the complete log:

```
minive:~$ nix log /nix/store/jbngkgfccs3s8474d14pm77r2ykalphz-rhash-1.4.4.drv
https://cache.nixos.org/4hx77r7m9ipp90lwwqammqiv1vjra4nc.narinfo
https://nix-community.cachix.org/4hx77r7m9ipp90lwwqammqiv1vjra4nc.narinfo
Running phase: unpackPhase
@nix {"action":"setPhase","phase":"unpackPhase"}
unpacking source archive /nix/store/ms1zpcb6l8ylwnx8nl8d6ir81y668z58-source
source root is source
Running phase: patchPhase
@nix {"action":"setPhase","phase":"patchPhase"}
applying patch /nix/store/5830qyd01q87yk0df1iqma9gaqm6y8gr-dont-fail-ln.patch
patching file configure
patching file librhash/Makefile
applying patch /nix/store/93jsw2ng51v8b7p31a82j8y8igl20k44-do-link-so.patch
patching file librhash/Makefile
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {"action":"setPhase","phase":"updateAutotoolsGnuConfigScriptsPhase"}
Running phase: configurePhase
@nix {"action":"setPhase","phase":"configurePhase"}
patching script interpreter paths in ./configure
./configure: interpreter directive changed from "#!/bin/sh" to "/nix/store/11p8ml1wgwbpbvs3plldql5slky2ymik-bash-5.2p37/bin/sh"
configure flags: --disable-static --prefix=/nix/store/4hx77r7m9ipp90lwwqammqiv1vjra4nc-rhash-1.4.4 --ar=ar --target=armv7l-unknown-linux-gnueabihf --disable-static --disable-lib-static
Checking for sources ... RHash 1.4.4 
Checking for target OS ... Linux 
Checking for gcc version ... gcc 14.2.1 
Checking for linker support for dlopen ... yes 
Checking for linker support for --version-script ... yes 
Checking for gettext ... found 
Checking for OpenSSL ... no 
Writing config.mak
Writing librhash/config.mak
Writing dist/librhash.pc
Running phase: buildPhase
@nix {"action":"setPhase","phase":"buildPhase"}
build flags: SHELL=/nix/store/11p8ml1wgwbpbvs3plldql5slky2ymik-bash-5.2p37/bin/bash
gcc -c -DUSE_GETTEXT -O2 -DNDEBUG -pipe -ffunction-sections -fdata-sections -fomit-frame-pointer -Wall -W -Wstrict-prototypes -Wnested-externs -Winline -Wpointer-arith -Wbad-function-cast -Wmissing-p>
gcc -c -DUSE_GETTEXT -O2 -DNDEBUG -pipe -ffunction-sections -fdata-sections -fomit-frame-pointer -Wall -W -Wstrict-prototypes -Wnested-externs -Winline -Wpointer-arith -Wbad-function-cast -Wmissing-p>
gcc -c -DUSE_GETTEXT -O2 -DNDEBUG -pipe -ffunction-sections -fdata-sections -fomit-frame-pointer -Wall -W -Wstrict-prototypes -Wnested-externs -Winline -Wpointer-arith -Wbad-function-cast -Wmissing-p>
gcc -c -DUSE_GETTEXT -O2 -DNDEBUG -pipe -ffunction-sections -fdata-sections -fomit-frame-pointer -Wall -W -Wstrict-prototypes -Wnested-externs -Winline -Wpointer-arith -Wbad-function-cast -Wmissing-p>
gcc -c -DUSE_GETTEXT -O2 -DNDEBUG -pipe -ffunction-sections -fdata-sections -fomit-frame-pointer -Wall -W -Wstrict-prototypes -Wnested-externs -Winline -Wpointer-arith -Wbad-function-cast -Wmissing-p>
gcc -c -DUSE_GETTEXT -O2 -DNDEBUG -pipe -ffunction-sections -fdata-sections -fomit-frame-pointer -Wall -W -Wstrict-prototypes -Wnested-externs -Winline -Wpointer-arith -Wbad-function-cast -Wmissing-p>
gcc -c -DUSE_GETTEXT -O2 -DNDEBUG -pipe -ffunction-sections -fdata-sections -fomit-frame-pointer -Wall -W -Wstrict-prototypes -Wnested-externs -Winline -Wpointer-arith -Wbad-function-cast -Wmissing-p>
gcc -c -DUSE_GETTEXT -O2 -DNDEBUG -pipe -ffunction-sections -fdata-sections -fomit-frame-pointer -Wall -W -Wstrict-prototypes -Wnested-externs -Winline -Wpointer-arith -Wbad-function-cast -Wmissing-p>
gcc -c -DUSE_GETTEXT -O2 -DNDEBUG -pipe -ffunction-sections -fdata-sections -fomit-frame-pointer -Wall -W -Wstrict-prototypes -Wnested-externs -Winline -Wpointer-arith -Wbad-function-cast -Wmissing-p>
gcc -c -DUSE_GETTEXT -O2 -DNDEBUG -pipe -ffunction-sections -fdata-sections -fomit-frame-pointer -Wall -W -Wstrict-prototypes -Wnested-externs -Winline -Wpointer-arith -Wbad-function-cast -Wmissing-p>
gcc -c -DUSE_GETTEXT -O2 -DNDEBUG -pipe -ffunction-sections -fdata-sections -fomit-frame-pointer -Wall -W -Wstrict-prototypes -Wnested-externs -Winline -Wpointer-arith -Wbad-function-cast -Wmissing-p>
gcc -c -DUSE_GETTEXT -O2 -DNDEBUG -pipe -ffunction-sections -fdata-sections -fomit-frame-pointer -Wall -W -Wstrict-prototypes -Wnested-externs -Winline -Wpointer-arith -Wbad-function-cast -Wmissing-p>
gcc -c -DUSE_GETTEXT -O2 -DNDEBUG -pipe -ffunction-sections -fdata-sections -fomit-frame-pointer -Wall -W -Wstrict-prototypes -Wnested-externs -Winline -Wpointer-arith -Wbad-function-cast -Wmissing-p>
cd librhash && make lib-shared
make[1]: Entering directory '/build/source/librhash'
sed -ne '1s/.*/{ global:/p; s/^RHASH_API.* \(rhash_[a-z0-9_]*\)(.*/  \1;/p; $s/.*/local: *; };/p' \
  rhash.h rhash_torrent.h | grep -v "rhash_wfile" > exports.sym
test "xlibrhash.so.1" = "xlibrhash.so.1.4.4" || ( \
  rm -f librhash.so.1 && \
  ln -s librhash.so.1.4.4 librhash.so.1 )
rm -f librhash.so
ln -s librhash.so.1 librhash.so
gcc -O2 -DNDEBUG -pipe -ffunction-sections -fdata-sections -fomit-frame-pointer -Wall -W -Wstrict-prototypes -Wnested-externs -Winline -Wpointer-arith -Wbad-function-cast -Wmissing-prototypes -Wmissi>
make[1]: Leaving directory '/build/source/librhash'
gcc calc_sums.o hash_print.o common_func.o hash_update.o file.o file_mask.o file_set.o find_file.o hash_check.o output.o parse_cmdline.o rhash_main.o win_utils.o librhash/librhash.so.1.4.4   -o rhash
buildPhase completed in 1 minutes 20 seconds
Running phase: checkPhase
@nix {"action":"setPhase","phase":"checkPhase"}
check flags: SHELL=/nix/store/11p8ml1wgwbpbvs3plldql5slky2ymik-bash-5.2p37/bin/bash VERBOSE=y test-full
/bin/sh tests/test_rhash.sh --shared --full ./rhash
 1. test with a text string:    Ok
 2. test stdin processing:      Ok
 3. test with 1Kb data file:    Ok
 4. test handling empty files:  Ok
 5. test default format:        Ok
 6. test %x, %b, %B modifiers:  Ok
 7. test %u modifier:           Ok
 8. test special characters:    Ok
 9. test file lists:            Ok
10. test eDonkey link:          Ok
11. test all hash options:      Ok
12. test checking all hashes:   Ok
13. test magnet links:          Ok
14. test bsd format checking:   Ok
15. test checking w/o filename: Ok
16. test checking embedded crc: Ok
17. test checking recursively:  Failed Subtest #1
obtained: ""
regexp:  /^a/b.data *OK/
Failed Subtest #2
obtained: ""
regexp:  /^check/a.b.data *OK/
Ok
18. test wrong sums detection:  Ok
19. test missig files:          Ok
20. test unverified files:      Failed
obtained: "test-empty.file@"
regexp:  /^test-empty.file@d.a.txt@$/
21. test update:                Ok
22. test *accept options:       Failed Subtest #1
obtained: ""
expected: "00000000  test_dir/a/file.bin"
Failed Subtest #2
obtained: ""
expected: "00000000  test_dir\a\file.txt"
Failed Subtest #3
obtained: ""
regexp:  /( Verifying test_dir.a.file\.bin )/
23. test ignoring of log files: Ok
24. test creating torrent file: Ok
25. test exit code:             Ok
Failed 6 checks
make: *** [Makefile:138: test-full] Error 1
```

### System metadata

nix-info is still building... i will add the output once it finished

### Notify maintainers

@andrewrk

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
GitHub: https://github.com/NixOS/nixpkgs/issues/390116

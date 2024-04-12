From: "ajkaanbal" <ajkaanbal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libarchive
Date: Fri, 12 Apr 2024 19:13:59 +0000
Message-ID: <300512.c2052382630@nixpkgs.nixlore.dev>
In-Reply-To: <300512@nixpkgs.nixlore.dev>
References: <300512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300512#issuecomment-2052382630
X-GitHub-Login: ajkaanbal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I use fedora and got the same error (it's my first time trying nix)

```bash
direnv: using devenv
direnv: .envrc changed, reloading
[1/0/7 built, 0.0 MiB DL] building libarchive-3.7.2 (autoreconfPhase): autoreconf: configure.ac: tracingdirenv: ([/usr/bin/direnv export fish]) is taking a while to execute. Use CTRL-C to give up.
error: builder for '/nix/store/3j3r92dzw82my5djw241vjligpjs1znr-libarchive-3.7.2.drv' failed with exit code 2;
       last 25 log lines:
       > Details for failing tests: /build/bsdtar_test.2024-04-12T18.22.14-000
       >
       > FAIL bsdtar_test (exit status: 1)
       >
       > ============================================================================
       > Testsuite summary for libarchive 3.7.2
       > ============================================================================
       > # TOTAL: 5
       > # PASS:  4
       > # SKIP:  0
       > # XFAIL: 0
       > # FAIL:  1
       > # XPASS: 0
       > # ERROR: 0
       > ============================================================================
       > See ./test-suite.log
       > Please report to libarchive-discuss@googlegroups.com
       > ============================================================================
       > make[3]: *** [Makefile:15447: test-suite.log] Error 1
       > make[3]: Leaving directory '/build/source'
       > make[2]: *** [Makefile:15555: check-TESTS] Error 2
       > make[2]: Leaving directory '/build/source'
       > make[1]: *** [Makefile:15796: check-am] Error 2
       > make[1]: Leaving directory '/build/source'
       > make: *** [Makefile:15798: check] Error 2
       For full logs, run 'nix log /nix/store/3j3r92dzw82my5djw241vjligpjs1znr-libarchive-3.7.2.drv'.
error: 1 dependencies of derivation '/nix/store/dswjw6y3f3n189w4f75c47g4rmk27rxq-cmake-3.28.3.drv' failed to build
error: 1 dependencies of derivation '/nix/store/w6hhwmyrpz0mrlarjv4pjhph8m7jz08r-brotli-1.1.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/i2rzaswam53nlb9qw5jlac28gh4fnwix-curl-8.6.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/fnq38wkliyb1l955wgwhcanvjakfmmpf-git-2.43.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/4da1i1bp7jqr64n9n66gjxsb1q7b12gl-devenv-profile.drv' failed to build
error:
       error: 2 dependencies of derivation '/nix/store/wr2kkm58cx56dw7bpd6z3rq2gzzp7pij-devenv-shell-env.drv' failed to build
```

my fs is ext4: `/dev/mapper/fedora-root on / type ext4 (rw,relatime,seclabel)` 

```bash
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.4-200.fc39.x86_64, Fedora Linux, 39 (Workstation Edition), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.21.1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
 ```
 my cpu
 ```
 model name	: 13th Gen Intel(R) Core(TM) i7-1355U
 ```

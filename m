From: "BlastboomStrice" <BlastboomStrice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] siril: 1.2.4 -> 1.2.6
Date: Sun, 09 Feb 2025 10:55:37 +0000
Message-ID: <377531.c2646175103@nixpkgs.nixlore.dev>
In-Reply-To: <377531@nixpkgs.nixlore.dev>
References: <377531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377531#issuecomment-2646175103
X-GitHub-Login: BlastboomStrice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I'm having an issue, I just updated my flakes and tried to build, but I get this error when building (I'm on nixos unstable):

`sudo nixos-rebuild switch --flake ~/.config/nixos-config/ --show-trace`:

```
building the system configuration...
error: builder for '/nix/store/qx2vam5x9hv2y52grg2b2pmd4gr7gy88-wcslib-8.4.drv' failed with exit code 1;
       last 25 log lines:
       >      /nix/store/wdap4cr3bnm685f27y9bb6q5b6q18msl-coreutils-9.5/bin/install -c -d -m 775 /nix/store/gl85376qan9mwwn6ak4acjk58iv7inj8-wcslib-8.4/share/doc/wcslib ; \
       >    fi
       > /nix/store/wdap4cr3bnm685f27y9bb6q5b6q18msl-coreutils-9.5/bin/install -c -m 444 ../wcslib.pdf /nix/store/gl85376qan9mwwn6ak4acjk58iv7inj8-wcslib-8.4/share/doc/wcslib
       > if [ ! -d "/nix/store/gl85376qan9mwwn6ak4acjk58iv7inj8-wcslib-8.4/share/doc/wcslib/html/search" ] ; then \
       >      /nix/store/wdap4cr3bnm685f27y9bb6q5b6q18msl-coreutils-9.5/bin/install -c -d -m 775 /nix/store/gl85376qan9mwwn6ak4acjk58iv7inj8-wcslib-8.4/share/doc/wcslib/html/search ; \
       >    fi
       > /nix/store/wdap4cr3bnm685f27y9bb6q5b6q18msl-coreutils-9.5/bin/install -c -m 444 ../html/* /nix/store/gl85376qan9mwwn6ak4acjk58iv7inj8-wcslib-8.4/share/doc/wcslib/html
       > /nix/store/wdap4cr3bnm685f27y9bb6q5b6q18msl-coreutils-9.5/bin/install -c -m 444 ../html/search/* /nix/store/gl85376qan9mwwn6ak4acjk58iv7inj8-wcslib-8.4/share/doc/wcslib/html/search
       > make[1]: Leaving directory '/build/wcslib-8.4/doxygen'
       > Running phase: fixupPhase
       > Patching '/nix/store/gl85376qan9mwwn6ak4acjk58iv7inj8-wcslib-8.4/lib/pkgconfig/wcslib.pc' includedir to output /nix/store/gl85376qan9mwwn6ak4acjk58iv7inj8-wcslib-8.4
       > shrinking RPATHs of ELF executables and libraries in /nix/store/gl85376qan9mwwn6ak4acjk58iv7inj8-wcslib-8.4
       > shrinking /nix/store/gl85376qan9mwwn6ak4acjk58iv7inj8-wcslib-8.4/lib/libwcs.so.8.4
       > shrinking /nix/store/gl85376qan9mwwn6ak4acjk58iv7inj8-wcslib-8.4/bin/fitshdr
       > shrinking /nix/store/gl85376qan9mwwn6ak4acjk58iv7inj8-wcslib-8.4/bin/sundazel
       > shrinking /nix/store/gl85376qan9mwwn6ak4acjk58iv7inj8-wcslib-8.4/bin/tofits
       > checking for references to /build/ in /nix/store/gl85376qan9mwwn6ak4acjk58iv7inj8-wcslib-8.4...
       > patching script interpreter paths in /nix/store/gl85376qan9mwwn6ak4acjk58iv7inj8-wcslib-8.4
       > stripping (with command strip and flags -S -p) in  /nix/store/gl85376qan9mwwn6ak4acjk58iv7inj8-wcslib-8.4/lib /nix/store/gl85376qan9mwwn6ak4acjk58iv7inj8-wcslib-8.4/bin
       > shrinking RPATHs of ELF executables and libraries in /nix/store/h7w87qb8rzjyn8jjrj5wjxh34ckpmrr0-wcslib-8.4-man
       > checking for references to /build/ in /nix/store/h7w87qb8rzjyn8jjrj5wjxh34ckpmrr0-wcslib-8.4-man...
       > gzipping man pages under /nix/store/h7w87qb8rzjyn8jjrj5wjxh34ckpmrr0-wcslib-8.4-man/share/man/
       > patching script interpreter paths in /nix/store/h7w87qb8rzjyn8jjrj5wjxh34ckpmrr0-wcslib-8.4-man
       > ERROR: noBrokenSymlinks: the symlink /nix/store/gl85376qan9mwwn6ak4acjk58iv7inj8-wcslib-8.4/share/doc/wcslib/wcslib is reflexive /nix/store/gl85376qan9mwwn6ak4acjk58iv7inj8-wcslib-8.4/share/doc/wcslib/wcslib
       > ERROR: noBrokenSymlinks: found 0 dangling symlinks and 1 reflexive symlinks
       For full logs, run 'nix log /nix/store/qx2vam5x9hv2y52grg2b2pmd4gr7gy88-wcslib-8.4.drv'.
error: 1 dependencies of derivation '/nix/store/85yn2ywslm0lms4qclhnn8ilq31435f7-siril-1.2.6.drv' failed to build
error: 1 dependencies of derivation '/nix/store/4g5v7b469pi3ahbz0fn28367v4nqgrgv-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/xiki0xc8yxcw7zjh6l76dll3i7ac76di-nixos-system-nixos-25.05.20250208.a79cfe0.drv' failed to build
```

From: "jimeh" <jimeh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs: fails to launch on macOS Sequoia 15.4
Date: Thu, 03 Apr 2025 02:04:59 +0000
Message-ID: <395169.c2774137131@nixpkgs.nixlore.dev>
In-Reply-To: <395169@nixpkgs.nixlore.dev>
References: <395169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395169#issuecomment-2774137131
X-GitHub-Login: jimeh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have done some digging for the sake of my Emacs [build script](https://github.com/jimeh/build-emacs-for-macos) and [nightly builds](https://github.com/jimeh/emacs-builds?tab=readme-ov-file) projects which use nix to setup immutable build environments.

TL;DR:

The root cause seems to be that macOS 15.4 will refuse to load any shared library that contains duplicate rpaths. And `libgccjit.0.dylib` in nixpkgs 24.11 contains two duplicates.

Longer:

Essentially `libgccjit.0.dylib` in the libgccjit v13.3.0 package in nixpkgs 24.11 contains two duplicate rpaths. Specifically it contains `@loader_path` and `/nix/store/laq2hijsy5102qxmhw2z42rafprbisgd-libSystem-B/lib` twice:

  `otool -l [...]`
```
$ otool -l /nix/store/fbbp3lf72sgbm4p080y268d535b5v8vl-libgccjit-13.3.0/lib/libgccjit.0.dylib | grep 'cmd LC_RPATH' -A 2
          cmd LC_RPATH
      cmdsize 32
         path @loader_path (offset 12)
--
          cmd LC_RPATH
      cmdsize 32
         path @loader_path (offset 12)
--
          cmd LC_RPATH
      cmdsize 80
         path /private/tmp/nix-build-libgccjit-13.3.0.drv-0/build/prev-gcc (offset 12)
--
          cmd LC_RPATH
      cmdsize 120
         path /private/tmp/nix-build-libgccjit-13.3.0.drv-0/build/prev-aarch64-apple-darwin/libstdc++-v3/src/.libs (offset 12)
--
          cmd LC_RPATH
      cmdsize 120
         path /private/tmp/nix-build-libgccjit-13.3.0.drv-0/build/prev-aarch64-apple-darwin/libstdc++-v3/libsupc++/.libs (offset 12)
--
          cmd LC_RPATH
      cmdsize 72
         path /nix/store/s6jdcyxyzqnpnlp3rl979zfhdhkp4ad5-libSystem-B/lib (offset 12)
--
          cmd LC_RPATH
      cmdsize 72
         path /nix/store/s6jdcyxyzqnpnlp3rl979zfhdhkp4ad5-libSystem-B/lib (offset 12)
--
          cmd LC_RPATH
      cmdsize 72
         path /nix/store/10r87kpkn4zrj0d1qhq8nfr8g2gf0imp-zlib-1.3.1/lib (offset 12)
```
I used [this](https://gcc.gnu.org/onlinedocs/jit/intro/tutorial01.html) libgccjit example program to test things. The program can be compiled just fine, but trying to run it yields the following error:
```
$ ./tut01-hello-world
dyld[33672]: Library not loaded: /nix/store/fbbp3lf72sgbm4p080y268d535b5v8vl-libgccjit-13.3.0/lib/libgccjit.0.dylib
  Referenced from: <8B80D7D1-F9CE-3FBA-A20F-C327FC54D571> /Users/jimeh/Projects/build-emacs-for-macos/tut01-hello-world
  Reason: tried: '/nix/store/fbbp3lf72sgbm4p080y268d535b5v8vl-libgccjit-13.3.0/lib/libgccjit.0.dylib' (duplicate LC_RPATH '@loader_path'), '/System/Volumes/Preboot/Cryptexes/OS/nix/store/fbbp3lf72sgbm4p080y268d535b5v8vl-libgccjit-13.3.0/lib/libgccjit.0.dylib' (no such file), '/nix/store/fbbp3lf72sgbm4p080y268d535b5v8vl-libgccjit-13.3.0/lib/libgccjit.0.dylib' (duplicate LC_RPATH '@loader_path'), '/usr/local/lib/libgccjit.0.dylib' (no such file), '/usr/lib/libgccjit.0.dylib' (no such file, not in dyld cache)
Abort trap: 6
```
If you however use `install_name_tool` to remove the two duplicate rpaths:
```
sudo install_name_tool -delete_rpath \
  '@loader_path' \
  /nix/store/fbbp3lf72sgbm4p080y268d535b5v8vl-libgccjit-13.3.0/lib/libgccjit.0.dylib
sudo install_name_tool -delete_rpath \
  '/nix/store/laq2hijsy5102qxmhw2z42rafprbisgd-libSystem-B/lib' \
  /nix/store/fbbp3lf72sgbm4p080y268d535b5v8vl-libgccjit-13.3.0/lib/libgccjit.0.dylib
```
Yielding the follow list of rpaths:

  `otool -l [...]`
```
$ otool -l /nix/store/fbbp3lf72sgbm4p080y268d535b5v8vl-libgccjit-13.3.0/lib/libgccjit.0.dylib | grep 'cmd LC_RPATH' -A 2
          cmd LC_RPATH
      cmdsize 32
         path @loader_path (offset 12)
--
          cmd LC_RPATH
      cmdsize 80
         path /private/tmp/nix-build-libgccjit-13.3.0.drv-0/build/prev-gcc (offset 12)
--
          cmd LC_RPATH
      cmdsize 120
         path /private/tmp/nix-build-libgccjit-13.3.0.drv-0/build/prev-aarch64-apple-darwin/libstdc++-v3/src/.libs (offset 12)
--
          cmd LC_RPATH
      cmdsize 120
         path /private/tmp/nix-build-libgccjit-13.3.0.drv-0/build/prev-aarch64-apple-darwin/libstdc++-v3/libsupc++/.libs (offset 12)
--
          cmd LC_RPATH
      cmdsize 72
         path /nix/store/laq2hijsy5102qxmhw2z42rafprbisgd-libSystem-B/lib (offset 12)
--
          cmd LC_RPATH
      cmdsize 72
         path /nix/store/d6ckz6arnkzb30fsy5jzlsc4qnghbms0-zlib-1.3.1/lib (offset 12)
```
Then the test program works just fine:
```
$ ./tut01-hello-world
hello world
```
Doing this, and some tweaks and dedupes to CFLAGS and LDFLAGS to avoid gccjit output having duplicate rpaths as well, I have managed to get my build script to create a working build of Emacs that runs on macOS 15.4, with native compilation and all.

In the short term for my own needs, I believe I'll need to update my nightly build process to force modify `libgccjit.0.dylib` to remove the duplicate rpaths before starting the build.

From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] setup-hooks: add fix-darwin-duplicate-lc-rpaths
Date: Wed, 16 Apr 2025 17:58:32 +0000
Message-ID: <398156.c2810312590@nixpkgs.nixlore.dev>
In-Reply-To: <398156@nixpkgs.nixlore.dev>
References: <398156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398156#issuecomment-2810312590
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to rebuild my system with the patch and got:
```
error: builder for '/nix/store/0x207714s0ay5i3dcbdpw2whhifwn85m-emacs-30.1.drv' failed with exit code 1;
       last 25 log lines:c/ -B/nix/store/07silh8lzma9q3sgvaqcxs5
       > checking for getaddrinfo_a in -lanl... no
       > checking for malloc_trim... no
       > checking for gnutls >= 2.12.2... yes
       > checking for libsystemd >= 222... no
       > checking for tree-sitter >= 0.20.2... yes
       > checking for sys/inotify.h... no
       > checking for libkqueue... no
       > checking for library containing kqueue... none required
       > checking for jpeglib 6b or later... -ljpeg
       > checking for lcms2... no
       > checking for library containing inflateEnd... -lz
       > checking for dladdr... yes
       > checking for dlfunc... no
       > checking for gcc_jit_context_acquire in -lgccjit... yes
       > checking for libgccjit.h... yes
       > configure: error: The installed libgccjit failed to compile and run a test program using
       > the libgccjit library; see config.log for the details of the failure.
       > The test program can be found here:
       > <https://gcc.gnu.org/onlinedocs/jit/intro/tutorial01.html>.
       > You can try compiling it yourself to investigate the issues.
       > Please report the issue to your distribution if libgccjit was installed
       > through that.
       > You can find the instructions on how to compile and install libgccjit from
       > source on this site:
       > <https://gcc.gnu.org/wiki/JIT>.
       For full logs, run 'nix log /nix/store/0x207714s0ay5i3dcbdpw2whhifwn85m-emacs-30.1.drv'.
error: 1 dependencies of derivation '/nix/store/k47pqpcaxxvq6n2jmw8wsm41d022zpl1-notmuch-0.39.drv' failed to build
```

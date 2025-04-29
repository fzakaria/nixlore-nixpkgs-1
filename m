From: "Saboti" <Saboti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs: fails to launch on macOS Sequoia 15.4
Date: Tue, 29 Apr 2025 09:26:10 +0000
Message-ID: <395169.c2838079252@nixpkgs.nixlore.dev>
In-Reply-To: <395169@nixpkgs.nixlore.dev>
References: <395169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395169#issuecomment-2838079252
X-GitHub-Login: Saboti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi everybody, could someone help me? I had sucesfully used the Workaround to build Emacs on macOS 15.4
>
> ```
>  programs.emacs = {
>     enable = true;
>     package = emacsPackage.override {
>       withNativeCompilation = false;
>     };
> ```
>
> But somehow my build is failing again:
>
> ```
> nix build .#darwinConfigurations.MB-FVFH2468Q0.system --extra-experimental-features 'nix-command flakes'
> error: builder for '/nix/store/yi61xg3mlxhdgmq1zna15apkshwn0cip-emacs-30.1.drv' failed with exit code 134;
>        last 25 log lines:
>        > checking for getaddrinfo_a in -lanl... no
>        > checking for malloc_trim... no
>        > checking for gnutls >= 2.12.2... yes
>        > checking for libsystemd >= 222... no
>        > checking for tree-sitter >= 0.20.2... yes
>        > checking for sys/inotify.h... no
>        > checking for libkqueue... no
>        > checking for library containing kqueue... none required
>        > checking for jpeglib 6b or later... -ljpeg
>        > checking for lcms2... no
>        > checking for library containing inflateEnd... -lz
>        > checking for dladdr... yes
>        > checking for dlfunc... no
>        > checking for gcc_jit_context_acquire in -lgccjit... yes
>        > checking for libgccjit.h... yes
>        > configure: error: The installed libgccjit failed to compile and run a test program using
>        > the libgccjit library; see config.log for the details of the failure.
>        > The test program can be found here:
>        > <https://gcc.gnu.org/onlinedocs/jit/intro/tutorial01.html>.
>        > You can try compiling it yourself to investigate the issues.
>        > Please report the issue to your distribution if libgccjit was installed
>        > through that.
>        > You can find the instructions on how to compile and install libgccjit from
>        > source on this site:
>        > <https://gcc.gnu.org/wiki/JIT>.
>        For full logs, run 'nix log /nix/store/yi61xg3mlxhdgmq1zna15apkshwn0cip-emacs-30.1.drv'.
> error: 1 dependencies of derivation '/nix/store/y39n5zpficsg7zy3yndhn3048c26xjga-activation-script.drv' failed to build
> error: 1 dependencies of derivation '/nix/store/3qyhpiyrg2q7gkprraxpadwkhwxg64sd-home-manager-generation.drv' failed to build
> error: 1 dependencies of derivation '/nix/store/r4jmgkc68b1c9q67548vz2aji4i72v9a-activation-TMUNDIN.drv' failed to build
> error (ignored): error: cannot unlink '"/private/tmp/nix-build-emacs-30.1.drv-5/source"': Directory not empty
> error: 1 dependencies of derivation '/nix/store/m89hj4s7srjdyjrn80mhkwh8j0my3vwg-darwin-system-25.05.73d5958.drv' failed to build
> error: Recipe `darwin` failed on line 14 with exit code 1
> ```
Maybe interesting for all who face the same Error. I found the Problem!
If you have a `home.activation.` defined the build is failing. I don't get why this happen.
This is my Code. Was tryng to automatically sync doom emacs:
```
  home.activation.doom-sync = lib.hm.dag.entryAfter ["writeBoundary"] ''
    echo "Doom sync..."
    if [[ -f ${config.xdg.configHome}/emacs/bin/doom ]]; then
      export PATH="${emacsPackage}/bin:${pkgs.git}/bin:$PATH"
      ${config.xdg.configHome}/emacs/bin/doom sync
      ${config.xdg.configHome}/emacs/bin/doom env
    fi
  '';
```

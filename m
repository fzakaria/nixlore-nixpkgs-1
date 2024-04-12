From: "colawithsauce" <colawithsauce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: Emacs with Ccache.
Date: Fri, 12 Apr 2024 14:09:12 +0000
Message-ID: <303625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303625
X-GitHub-Login: colawithsauce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. `nix repl`, enter repl mode.
2. type `:b with import <nixpkgs> {}; emacs29-pgtk.override { stdenv = ccacheStdenv; }`, and get:
```
nix-repl> :b with import <nixpkgs> {}; emacs29-pgtk.override { stdenv = ccacheStdenv; }
error: builder for '/nix/store/j8vdqdimingm1lzd59miwmj7czmyvvdr-emacs-pgtk-29.2.drv' failed with exit code 1;
       last 10 log lines:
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
       For full logs, run 'nix-store -l /nix/store/j8vdqdimingm1lzd59miwmj7czmyvvdr-emacs-pgtk-29.2.drv'.
```
### Build log

https://gist.github.com/colawithsauce/d66e0356ca69ad3f932683883629d988

### Additional context

I also tried neovim-nightly, it successed.
```
nix-repl> :b with import <nixpkgs> { overlays = [(import (builtins.fetchTarball {url = https://github.com/nix-community/neovim-nightly-overlay/archive/master.tar.gz;}))];}; neovim-
nightly.override { stdenv = ccacheStdenv; }

This derivation produced the following outputs:
  debug -> /nix/store/bcprxlk8c6j8y2l22q3b82gk9d24qrjn-neovim-unwrapped-18ee9f9-debug
  out -> /nix/store/p3fscwg52kvkk4ppsl56g7h01mj2qp2y-neovim-unwrapped-18ee9f9
```
and here is my `~/.config/nixpkgs/config.nix`
```nix
{ 
  allowUnfree = true; 
  packageOverrides = pkgs: {
    nur = import (builtins.fetchTarball "https://github.com/nix-community/NUR/archive/master.tar.gz") {
      inherit pkgs;
    };
    ccacheWrapper = pkgs.ccacheWrapper.override {
      extraConfig = ''
          export CCACHE_COMPRESS=1
          export CCACHE_DIR="/nix/var/cache/ccache"
          export CCACHE_UMASK=007
      '';
    };
  };
}
```
### Notify maintainers

I don't know who to notify for this issue.

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
❯ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/88hr9j7a1r9qrvv7xnfyjmd1ww459krl-nix-info
copying path '/nix/store/88hr9j7a1r9qrvv7xnfyjmd1ww459krl-nix-info' from 'https://mirrors.ustc.edu.cn/nix-channels/store'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.7.12-x64v2-xanmod1-1, Arch Linux, noversion, rolling`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/home/colawithsauce/.nix-defexpr/channels/nixpkgs
````
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/303625

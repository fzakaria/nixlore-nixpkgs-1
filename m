From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs: `withPackages` doesn't work with Doom Emacs
Date: Sun, 19 Nov 2023 11:49:39 +0000
Message-ID: <267548.c1817830575@nixpkgs.nixlore.dev>
In-Reply-To: <267548@nixpkgs.nixlore.dev>
References: <267548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267548#issuecomment-1817830575
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Supposing this is because Nixpkgs is the buggy part, the typical course of action is to reproduce this bug with a minimal configuration - extra points for one without doom.

Makes sense, I'll try to reproduce it with a minimal config later.

> Maybe try to doom install with an empty emacs, as you already did, and then doom sync afterwards with your package filled emacs.

I did try running `nix shell nixpkgs#emacs` and installed Doom successfully with it, but subsequent invocations of the `doom` script yields the same error if the `emacs` binary is used from `withPackages` derivation. Also I've got a feeling that packages installed in `withPackages` are not picked up because I had to manually recompile `libvterm`, which supposed to be already compiled for `emacs.pkgs.vterm`. But I'm guessing that's outside of the scope for this issue.

---

Here's what I dug out this far:

```
[azahi@eonwe:~]$ cat /nix/store/22z7ja19nhvwp8lh3j5q4xrc3jr1ckjj-emacs-packages-deps/share/emacs/site-lisp/site-start.el
(let ((inhibit-message t))
  (load "/nix/store/4sbqs4ksaf7kcv0nh96s0qwkig4zxzcq-emacs-with-packages-29.1/share/emacs/site-lisp/site-start"))
;; "/nix/store/22z7ja19nhvwp8lh3j5q4xrc3jr1ckjj-emacs-packages-deps/share/emacs/site-lisp" is added to load-path in wrapper.sh
;; "/nix/store/22z7ja19nhvwp8lh3j5q4xrc3jr1ckjj-emacs-packages-deps/share/emacs/native-lisp" is added to native-comp-eln-load-path in wrapper.sh
(add-to-list 'exec-path "/nix/store/22z7ja19nhvwp8lh3j5q4xrc3jr1ckjj-emacs-packages-deps/bin")


[azahi@eonwe:~]$ file /nix/store/4sbqs4ksaf7kcv0nh96s0qwkig4zxzcq-emacs-with-packages-29.1/share/emacs/site-lisp/site-start
/nix/store/4sbqs4ksaf7kcv0nh96s0qwkig4zxzcq-emacs-with-packages-29.1/share/emacs/site-lisp/site-start: cannot open `/nix/store/4sbqs4ksaf7kcv0nh96s0qwkig4zxzcq-emacs-with-packages-29.1/share/emacs/site-lisp/site-start' (No such file or directory)

[azahi@eonwe:~]$ ls -lha /nix/store/22z7ja19nhvwp8lh3j5q4xrc3jr1ckjj-emacs-packages-deps/bin
total 1.0K
dr-xr-xr-x 2 root root 2 Jan  1  1970 .
dr-xr-xr-x 4 root root 4 Jan  1  1970 ..
```

Looks like [this](https://github.com/NixOS/nixpkgs/blob/498738589e1a3dab567c2d3abcc4b8c984a6f9c4/pkgs/build-support/emacs/wrapper.nix#L162) part generates a `load` that points to a non-existent file when there's `withPackages` involved. Plain `emacs` has a proper site-lisp, which I'm guessing already comes bundled with Emacs. Will this be enough to warrant a fix for Nixpkgs?

As a side note, I recon [this](https://github.com/doomemacs/doomemacs/blob/master/lisp/doom-cli.el#L28-L43) is the offending part for Doom. Deleting this part makes the `doom` script work. It also looks like only the `doom` CLI utility is affected because when I simply run `emacs` the error does not occur.

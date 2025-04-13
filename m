From: "jasonjckn" <jasonjckn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs: fails to launch on macOS Sequoia 15.4
Date: Sun, 13 Apr 2025 02:59:05 +0000
Message-ID: <395169.c2799563593@nixpkgs.nixlore.dev>
In-Reply-To: <395169@nixpkgs.nixlore.dev>
References: <395169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395169#issuecomment-2799563593
X-GitHub-Login: jasonjckn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also tested patch 398156, and saw no difference in error. 

Patch 398156 didn't remove dupes for me. I manually removed dupes from libgccjit.0.dylib using otool, and hit new errors.

The approach i took involved trying to build emacs macport and editing https://github.com/NixOS/nixpkgs/blob/nixos-24.11/pkgs/applications/editors/emacs/make-emacs.nix , and i think i -almost- got a working build. I set LIBRARY_PATH = "", per @jimeh, and similar kinds of changes of that sort.  

Was able to get past configure stage at least, but the native-comp generated ELN files had duplicate rpath issue as well. 
```
Native elisp load failed: "/private/tmp/nix-build-nix-emacs-mac-30.drv-18/source/native-lisp/30.1.50-432d0b90/comp-7672a6ed-3623bae0.eln", "dlopen(/private/tmp/nix-build-nix-emacs-mac-30.drv-18/source/native-lisp/30.1.50-432d0b90/comp-7672a6ed-3623bae0.eln, 0x0001): tried: '/private/tmp/nix-build-nix-emacs-mac-30.drv-18/source/native-lisp/30.1.50-432d0b90/comp-7672a6ed-3623bae0.eln' (duplicate LC_RPATH '/nix/store/j2slpwgyy4w7zjjfyhhpsc7fkg1s19z3-libSystem-B/lib'), '/System/Volumes/Preboot/Cryptexes/OS/private/tmp/nix-build-nix-emacs-mac-30.drv-18/source/native-lisp/30.1.50-432d0b90/comp-7672a6ed-3623bae0.eln' (no such file), '/private/tmp/nix-build-nix-emacs-mac-30.drv-18/source/native-lisp/30.1.50-432d0b90/comp-7672a6ed-3623bae0.eln' (duplicate LC_RPATH '/nix/store/j2slpwgyy4w7zjjfyhhpsc7fkg1s19z3-libSystem-B/lib')"
make[3]: *** [Makefile:285: ../lisp/composite.elc] Error 255
make[2]: *** [Makefile:940: ../lisp/composite.elc] Error 2
```

EDIT: fyi, if you tried https://github.com/NixOS/nixpkgs/pull/398156 and it didn't dedupe, try again, there's a new update.

From: "jasonjckn" <jasonjckn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] setup-hooks: add fix-darwin-duplicate-lc-rpaths
Date: Mon, 14 Apr 2025 01:24:02 +0000
Message-ID: <398156.c2800256082@nixpkgs.nixlore.dev>
In-Reply-To: <398156@nixpkgs.nixlore.dev>
References: <398156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398156#issuecomment-2800256082
X-GitHub-Login: jasonjckn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@chadac If you're referring to the test program in the `configure` stage, i was able to get past that after some effort, but I couldn't get past `make` with errors like this 
```
Native elisp load failed: "/private/tmp/nix-build-nix-emacs-mac-30.drv-18/source/native-lisp/30.1.50-432d0b90/comp-7672a6ed-3623bae0.eln", "dlopen(/private/tmp/nix-build-nix-emacs-mac-30.drv-18/source/native-lisp/30.1.50-432d0b90/comp-7672a6ed-3623bae0.eln, 0x0001): tried: '/private/tmp/nix-build-nix-emacs-mac-30.drv-18/source/native-lisp/30.1.50-432d0b90/comp-7672a6ed-3623bae0.eln' (duplicate LC_RPATH '/nix/store/j2slpwgyy4w7zjjfyhhpsc7fkg1s19z3-libSystem-B/lib'), '/System/Volumes/Preboot/Cryptexes/OS/private/tmp/nix-build-nix-emacs-mac-30.drv-18/source/native-lisp/30.1.50-432d0b90/comp-7672a6ed-3623bae0.eln' (no such file), '/private/tmp/nix-build-nix-emacs-mac-30.drv-18/source/native-lisp/30.1.50-432d0b90/comp-7672a6ed-3623bae0.eln' (duplicate LC_RPATH '/nix/store/j2slpwgyy4w7zjjfyhhpsc7fkg1s19z3-libSystem-B/lib')"
make[3]: *** [Makefile:285: ../lisp/composite.elc] Error 255
make[2]: *** [Makefile:940: ../lisp/composite.elc] Error 2
```

You can see comp-xxx.eln is a native compiled elisp file. This is the error that had me second guessing things. 

If you'd like i can try to package up my failed build, and post it here in a zip, the approach i took involved trying to build emacs macport and editing https://github.com/NixOS/nixpkgs/blob/nixos-24.11/pkgs/applications/editors/emacs/make-emacs.nix . I don't think i'll have much more time to spend on this until next weekend, and i'm not sure i have what it takes to solve this one. If you have some other manner of testing libgccjit's output, then that works just as well too, in which case, we can chalk it up to emacs package issues. 

I did test your most recent PR, and it looks good to me, in terms of deduping libgccjit dylib rpath.

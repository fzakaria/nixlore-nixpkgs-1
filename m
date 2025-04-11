From: "gcv" <gcv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs: fails to launch on macOS Sequoia 15.4
Date: Fri, 11 Apr 2025 16:36:13 +0000
Message-ID: <395169.c2797424723@nixpkgs.nixlore.dev>
In-Reply-To: <395169@nixpkgs.nixlore.dev>
References: <395169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395169#issuecomment-2797424723
X-GitHub-Login: gcv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried the workaround of removing duplicate rpath entries from `libgccjit.0.dylib`, but it was not enough. It looks like precompiled `.eln` files that ship with the `emacs` package (I use `emacs-nox`) also have duplicate rpath entries. I didn't try cleaning those up manually.

```
$ /nix/store/dwqbh7x8jmbj9h0dh2s3kgalm9vk8v4x-emacs-nox-30.1/bin/emacs
Error using execdir /nix/store/dwqbh7x8jmbj9h0dh2s3kgalm9vk8v4x-emacs-nox-30.1/bin/:
emacs: dlopen(/nix/store/dwqbh7x8jmbj9h0dh2s3kgalm9vk8v4x-emacs-nox-30.1/bin/../lib/emacs/30.1/native-lisp/30.1-87b5a26b/preloaded/window-0d1b8b93-70443922.eln, 0x0001): tried: '/nix/store/dwqbh7x8jmbj9h0dh2s3kgalm9vk8v4x-emacs-nox-30.1/bin/../lib/emacs/30.1/native-lisp/30.1-87b5a26b/preloaded/window-0d1b8b93-70443922.eln' (duplicate LC_RPATH '/nix/store/155mdir2ayga8fvki7sl9h67f8cf7m1i-libgccjit-14-20241116/lib'), '/System/Volumes/Preboot/Cryptexes/OS/nix/store/dwqbh7x8jmbj9h0dh2s3kgalm9vk8v4x-emacs-nox-30.1/bin/../lib/emacs/30.1/native-lisp/30.1-87b5a26b/preloaded/window-0d1b8b93-70443922.eln' (no such file), '/nix/store/dwqbh7x8jmbj9h0dh2s3kgalm9vk8v4x-emacs-nox-30.1/bin/../lib/emacs/30.1/native-lisp/30.1-87b5a26b/preloaded/window-0d1b8b93-70443922.eln' (duplicate LC_RPATH '/nix/store/155mdir2ayga8fvki7sl9h67f8cf7m1i-libgccjit-14-20241116/lib'), '/nix/store/dwqbh7x8jmbj9h0dh2s3kgalm9vk8v4x-emacs-nox-30.1/lib/emacs/30.1/native-lisp/30.1-87b5a26b/preloaded/window-0d1b8b93-70443922.eln' (duplicate LC_RPATH '/nix/store/155mdir2ayga8fvki7sl9h67f8cf7m1i-libgccjit-14-20241116/lib'), '/System/Volumes/Preboot/Cryptexes/OS/nix/store/dwqbh7x8jmbj9h0dh2s3kgalm9vk8v4x-emacs-nox-30.1/lib/emacs/30.1/native-lisp/30.1-87b5a26b/preloaded/window-0d1b8b93-70443922.eln' (no such file), '/nix/store/dwqbh7x8jmbj9h0dh2s3kgalm9vk8v4x-emacs-nox-30.1/lib/emacs/30.1/native-lisp/30.1-87b5a26b/preloaded/window-0d1b8b93-70443922.eln' (duplicate LC_RPATH '/nix/store/155mdir2ayga8fvki7sl9h67f8cf7m1i-libgccjit-14-20241116/lib')
```

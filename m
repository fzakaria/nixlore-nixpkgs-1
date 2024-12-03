From: "jasonjckn" <jasonjckn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Emacs fails with libgccjit.so: error invoking gcc driver
Date: Tue, 03 Dec 2024 09:43:31 +0000
Message-ID: <360412.c2514018543@nixpkgs.nixlore.dev>
In-Reply-To: <360412@nixpkgs.nixlore.dev>
References: <360412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/360412#issuecomment-2514018543
X-GitHub-Login: jasonjckn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I too am able to reproduce this on Darwin with Nix release 24.11, emacs v30 branch, using emacs-overlay and an M4 processor
```
Compiling /Users/j/.emacs/fm30/.local/straight/build-30.0.92/inheritenv/inheritenv.el...
Warning (evil-collection): Make sure to set `evil-want-keybinding' to nil before loading evil or evil-collection.

See https://github.com/emacs-evil/evil-collection/issues/60 for more details.
ld: library not found for -lSystem
libgccjit.so: error: error invoking gcc driver
/Users/j/.emacs/fm30/.local/straight/build-30.0.92/inheritenv/inheritenv.el: Error Internal native compiler error: "failed to compile", "/Users/j/.emacs/fm30/.local/cache/eln/30.0.92-a3adebf0/inheritenv-4086f0b4-cde89279.eln", "error invoking gcc driver"
ld: library not found for -lSystem
ld: library not found for -lSystem
libgccjit.so: error: error invoking gcc driver
/Users/j/.emacs/fm30/.local/straight/build-30.0.92/evil-collection/modes/so-long/evil-collection-so-long.el: Error Internal native compiler error: "failed to compile", "/Users/j/.emacs/fm30/.local/cache/eln/30.0.92-a3adebf0/evil-collection-so-long-e0dc7c2b-74f4ddb9.eln", "error invoking gcc driver"
libgccjit.so: error: error invoking gcc driver
/Users/j/.emacs/fm30/.local/straight/build-30.0.92/nix-mode/nix.el: Error Internal native compiler error: "failed to compile", "/Users/j/.emacs/fm30/.local/cache/eln/30.0.92-a3adebf0/nix-0f61d268-a1f916d0.eln", "error invoking gcc driver"
ld: library not found for -lSystem
libgccjit.so: error: error invoking gcc driver
/Users/j/.emacs/fm30/.local/straight/build-30.0.92/envrc/envrc.el: Error Internal native compiler error: "failed to compile", "/Users/j/.emacs/fm30/.local/cache/eln/30.0.92-a3adebf0/envrc-aa67a1ba-32efa594.eln", "error invoking gcc driver"
ld: library not found for -lSystem
libgccjit.so: error: error invoking gcc driver
/Users/j/.emacs/fm30/.local/straight/build-30.0.92/magit-section/magit-section.el: Error Internal native compiler error: "failed to compile", "/Users/j/.emacs/fm30/.local/cache/eln/30.0.92-a3adebf0/magit-section-cbff8b04-b828c58a.eln", "error invoking gcc driver"
Compilation finished.
Compiling /Users/j/.emacs/fm30/.local/straight/build-30.0.92/evil-nerd-commenter/evil-nerd-commenter.el...
ld: library not found for -lSystem
libgccjit.so: error: error invoking gcc driver
/Users/j/.emacs/fm30/.local/straight/build-30.0.92/evil-nerd-commenter/evil-nerd-commenter.el: Error Internal native compiler error: "failed to compile", "/Users/j/.emacs/fm30/.local/cache/eln/30.0.92-a3adebf0/evil-nerd-commenter-378efc80-57d2759d.eln", "error invoking gcc driver"
Compiling /Users/j/.emacs/fm30/.local/straight/build-30.0.92/smartparens/smartparens-html.el...
Compiling /Users/j/.emacs/fm30/.local/straight/build-30.0.92/evil-nerd-commenter/evil-nerd-commenter-sdk.el...
ld: library not found for -lSystem
ld: library not found for -lSystem
libgccjit.so: error: error invoking gcc driver
/Users/j/.emacs/fm30/.local/straight/build-30.0.92/smartparens/smartparens-html.el: Error Internal native compiler error: "failed to compile", "/Users/j/.emacs/fm30/.local/cache/eln/30.0.92-a3adebf0/smartparens-html-1b1cbca5-f96d7805.eln", "error invoking gcc driver"
libgccjit.so: error: error invoking gcc driver
/Users/j/.emacs/fm30/.local/straight/build-30.0.92/evil-nerd-commenter/evil-nerd-commenter-sdk.el: Error Internal native compiler error: "failed to compile", "/Users/j/.emacs/fm30/.local/cache/eln/30.0.92-a3adebf0/evil-nerd-commenter-sdk-529dbf54-2e6052f7.eln", "error invoking gcc driver"
```

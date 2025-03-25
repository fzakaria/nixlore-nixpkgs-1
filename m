From: "midnightveil" <midnightveil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: disable hardening for embedded (kernel=none) targets
Date: Tue, 25 Mar 2025 09:29:51 +0000
Message-ID: <378825.c2750633819@nixpkgs.nixlore.dev>
In-Reply-To: <378825@nixpkgs.nixlore.dev>
References: <378825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378825#issuecomment-2750633819
X-GitHub-Login: midnightveil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, so, closing this, because of `hardening_unsupported_flags`:

https://github.com/NixOS/nixpkgs/blob/bc411b49876461723c419c8dacf160aa551b374d/pkgs/build-support/cc-wrapper/default.nix#L682-L683

We *already* disable the hardening flags if we're compiling for `newlib`, which is the case for `isNone` targets already:

https://github.com/NixOS/nixpkgs/blob/a097cc53a871584bc35c332f61eb8cf3885ff90c/lib/systems/default.nix#L112

This is probably why there were only 44 changes (mostly in some uboot compiles), and the second commit didn't add any more.

This is also the case if you specify a target triple instead of using the recommended `pkgsCross.aarch64-embedded`:
```
nix-repl>  (import <nixpkgs> { crossSystem.config = "aarch64-unknown-none-elf"; }).stdenv.targetPlatform.libc
"newlib"
```
Though (as, I was probably confused in the past), `aarch64-unknown-linux-gnu` won't get this treatment (somewhat expectedly, however, though various embedded builds "support" it as the prefix).

---

What this didn't solve, is `clang`. `clang` doesn't have a `targetPlatform` usually; much of the infrastructure in "gcc-like".
```bash
nix-shell:~/code/github/nixpkgs]$ NIX_DEBUG=1 clang -target riscv64-none-elf
HARDENING: disabled flags: pacret pie stackclashprotection fortify3 shadowstack trivialautovarinit
HARDENING: Is active (not completely disabled with "all" flag)
HARDENING: enabling pic
HARDENING: enabling format
HARDENING: enabling zerocallusedregs
HARDENING: enabling stackprotector
HARDENING: enabling fortify
HARDENING: enabling strictoverflow
extra flags before to /nix/store/f74fi945gdb4yg8vcj0xlhn9ckrdcwmi-clang-18.1.8/bin/clang:
```
Compare with e.g., `pkgsCross.riscv64-embedded.stdenv.cc`:
```bash
[nix-shell:~/code/github/nixpkgs]$ NIX_DEBUG=1 riscv64-none-elf-gcc
HARDENING: disabled flags: pacret pie pic stackclashprotection fortify3 shadowstack format zerocallusedregs stackprotector fortify strictoverflow trivialautovarinit
```
Now, what's (somewhat) hilarious, is that we can actually get this intended behaviour, by requesting `pkgsCross.riscv64-embedded.buildPackages.clang`. This re-uses the same "clang" package, but builds the cc-wrapper so that we get:
```
[nix-shell:~/code/github/nixpkgs]$ NIX_DEBUG=1 riscv64-none-elf-clang
HARDENING: disabled flags: pacret pie pic stackclashprotection fortify3 shadowstack format zerocallusedregs stackprotector fortify strictoverflow trivialautovarinit
extra flags before to /nix/store/9wk0c4i44g7jgxvk4x4dkli743845hvy-clang-18.1.8/bin/clang:
  -target
  riscv64-none-elf
```
So in essence, a fix for the "hardening issue" (not the random extra compile arguments that point the compilers at random sysroots for gcc even if its clang, etc), is to fix clang so that these are applied dynamically based on the `-target` argument. However, what was recently done is https://github.com/NixOS/nixpkgs/pull/323869 which adds a warning for this case (though it would be nice to explain how to "actually" do it).

---

Looks like Wanja's lovely "just merge the directories from unwrapped clang into clang" is probably still the way to go for clang compilers, but for the gcc ones we shouldn't need `hardeningDisable = ["all"]` anymore. (and the combination makes it not necessary).

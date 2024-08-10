From: "isker" <isker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: emacs-macport hangs during dumping (`temacs`)
Date: Sat, 10 Aug 2024 17:15:08 +0000
Message-ID: <333731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333731
X-GitHub-Login: isker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Run `nix build nixpkgs/aa9cfafc2a8dd21b11359ef32e318246d8de226c#emacs-macport --rebuild --keep-failed --print-build-logs`

(That is the latest commit on `nixpkgs-24.05-darwin`, but it happens on `master` and any other commit I try as well.)

Build hangs during `temacs`:
```
emacs-mac-macport> env -i ./temacs --batch --no-build-details -l loadup --temacs=pbootstrap \
emacs-mac-macport>      --bin-dest /nix/store/bd3j5bkmy0h9aqjnch8cgvk039rh04f1-emacs-mac-macport-29.1/bin/ --eln-dest /nix/store/bd3j5bkmy0h9aqjnch8cgvk039rh04f1-emacs-mac-macport-29.1/lib/emacs/29.1/
```
It just sits there, doing nothing as far as I can tell, indefinitely.

### Build log
https://gist.github.com/isker/fc551686208211b4630db1f242f6cf74

### Additional context
I was trying to build a newer "unreleased" version of the macport from https://bitbucket.org/mituharu/emacs-mac/src/work/, experienced these hangs, and realized they happen on the current version in nixpkgs as well.

I can get past the `temacs` step when building `emacs29` just fine, or when building the macport outside of nix.  (It completes in an instant.)  It's only the macport nix build that seems to suffer from this hang.

I am pretty clueless here, but here's a sample I took from Activity Monitor: https://gist.github.com/isker/6a8c8a1f07a5268c6854dfdf9518df45.

### Notify maintainers

Maintainers that are macport users as far as I'm aware:
@jwiegley (who reports build failures that seemingly come later in the build in #331583, which makes this more interesting)
@Atemu

If you have any advice for how to debug further, I'd appreciate it.

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
λ nix-shell -p nix-info --run "nix-info -m"
error:
       … <borked>

         at «none»:0: (source not available)

       … while calling the 'import' builtin

         at «string»:1:18:

            1| {...}@args: with import <nixpkgs> args; (pkgs.runCommandCC or pkgs.runCommand) "shell" { buildInputs = [ (nix-info) ]; } ""
             |                  ^

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: file 'nixpkgs' was not found in the Nix search path (add it using $NIX_PATH or -I)

       at «none»:0: (source not available)

λ nix shell nixpkgs#nix-info --command nix-info -m
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.5.0, macOS 14.5`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `""`
 - channels(isker): `"darwin, home-manager"`
 - nixpkgs: `not found`
```
But I experience the same hangs on another intel macbook as well.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/333731

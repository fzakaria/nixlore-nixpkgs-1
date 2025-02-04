From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Modify Documentation: generating and installnig shell completion files when cross-compiling
Date: Tue, 04 Feb 2025 12:20:40 +0000
Message-ID: <379330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379330
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the problem

Some programs need to be invoked to generate their shell completion files, rather than shipping manually written or pre-generated files alongside the source code, for example [`tree-sitter complete`](https://tree-sitter.github.io/tree-sitter/cli/complete.html?highlight=shell#tree-sitter-complete).

Different package have solved this in different ways, and the currently documented way is, to me, more limiting than it could be. A few different solutions have cropped up all over nixpkgs, I am listing the ones I've seen.

## Broken way

The obvious way to use this when packaging the program will lead to failures when cross-compiling, if the build platform cannot execute the host platform:
```nix
  postInstall = ''
    installShellCompletion --cmd foobar \
      --bash <("$out/bin/foobar" --bash-completion) \
      --fish <("$out/bin/foobar" --fish-completion) \
      --zsh <("$out/bin/foobar" --zsh-completion)
  '';
```
When cross-compiling (e.g: `x86_64-linux` to `aarch64-linux`), `$out/bin/foobar` is built for the host platform, not the build platform, and might not be able to be executed by the builder.

## Don't generate shell completion when cross-compiling

This is generally the easiest solution to come up with (and probably the most popular?). It _does_ fix cross-compilation failures, but leads to a degraded experience when installing the cross-compiled package.

On double checking the documentation for this issue, it seems to be the current documented way of handling cross-compilation for packages which generate their completion scripts.
```nix
  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
    installShellCompletion --cmd foobar \
      --bash <("$out/bin/foobar" --bash-completion) \
      --fish <("$out/bin/foobar" --fish-completion) \
      --zsh <("$out/bin/foobar" --zsh-completion)
  '';
```
## Copy shell completion from `buildPackage` analog

I hadn't seen this before reading #377333. Unfortunately, this could mean that a package which fails to build on the builder will fail to cross-compile to any other target (due to having the failing build package in its closure), even if it otherwise would have compiled successfully.

I also think it could _potentially_ be broken if the files reference the `buildPackage` executable as part of their completion script, instead of `$out/bin/<cross-compiled-program>`.
```nix
  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
    installShellCompletion --cmd foobar \
      --bash <("$out/bin/foobar" --bash-completion) \
      --fish <("$out/bin/foobar" --fish-completion) \
      --zsh <("$out/bin/foobar" --zsh-completion)
    '' + lib.optionalString (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
      installShellCompletion --cmd tree-sitter \
        --bash ${buildPackages.foobar}/share/bash-completion/completions/*.bash \
        --zsh ${buildPackages.foobar}/share/zsh/site-functions/* \
        --fish ${buildPackages.foobar}/share/fish/*/*
    '';
```
## Generate shell completion with target emulation

This is the solution I recommend when reviewing PRs, and feels to me like the best way to handle this: it actually ships the completion file when cross-compiling, and should avoid the trap of any lingering `buildPackage` references in the completion scripts.
```nix
    postInstall = 
      let 
        emulator = stdenv.hostPlatform.emulator buildPackages;
      in ''
        installShellCompletion --cmd foobar \
          --bash <(${emulator} "$out/bin/foobar" --bash-completion) \
          --fish <(${emulator} "$out/bin/foobar" --fish-completion) \
          --zsh <(${emulator} "$out/bin/foobar" --zsh-completion)
    '';
```
### Proposed solution
```markdown
I would propose modifying the documentation to instead use the following example:


{
  nativeBuildInputs = [ installShellFiles ];
    postInstall = 
      let 
        emulator = stdenv.hostPlatform.emulator buildPackages;
      in ''
        installShellCompletion --cmd foobar \
          --bash <(${emulator} "$out/bin/foobar" --bash-completion) \
          --fish <(${emulator} "$out/bin/foobar" --fish-completion) \
          --zsh <(${emulator} "$out/bin/foobar" --zsh-completion)
      '';
}
```
### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this request is not already implemented in the latest [NixOS](https://nixos.org/manual/nixos/unstable/) or [Nixpkgs](https://nixos.org/manual/nixpkgs/unstable/) manuals.
- [x] I assert that this is not a [duplicate of an existing documentation issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+label%3A%229.needs%3A+documentation%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/379330

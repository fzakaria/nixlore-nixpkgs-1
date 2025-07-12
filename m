From: "jjramsey" <jjramsey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Manual example for building Emacs with packages does not build
Date: Sat, 12 Jul 2025 00:45:09 +0000
Message-ID: <424472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/424472
X-GitHub-Login: jjramsey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the problem

I was trying to use "Example 7. Nix expression to build Emacs with packages (emacs.nix)" from the [NixOS manual](https://nixos.org/manual/nixos/unstable/) as a example for my own configuration, and when it didn't work, I did a sanity check and tried building the example code. I copied and pasted it into a file named "emacs.nix" and ran `nix-build emacs.nix` as recommended by the manual.

Here are the errors that I got:
```
error:
       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'emacs-with-packages-30.1'
         whose name attribute is located at /nix/store/nrfgfqpdc5rdx8dd4h7y60c3h0qi100y-nixos-25.05/nixos/pkgs/stdenv/generic/make-derivation.nix:480:13

       … while evaluating attribute 'deps' of derivation 'emacs-with-packages-30.1'
         at /nix/store/nrfgfqpdc5rdx8dd4h7y60c3h0qi100y-nixos-25.05/nixos/pkgs/applications/editors/emacs/build-support/wrapper.nix:63:5:
           62|     # one path to the load lists
           63|     deps =
             |     ^
           64|       runCommand "emacs-packages-deps"

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: undefined variable 'undo-tree'
       at /home/jjramsey/test-emacs-build/emacs.nix:40:5:
           39|   ++ (with epkgs.melpaPackages; [
           40|     undo-tree      # ; <C-x u> to show the undo tree
             |     ^
           41|     zoom-frm       # ; increase/decrease font size for all buffers %lt;C-x C-+>
```
Interestingly enough, this was similar to the error I got (except I was trying to install kdl-mode from `melpaPackages`), but got the same complaint about missing documentation

### Proposed solution
```markdown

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
GitHub: https://github.com/NixOS/nixpkgs/issues/424472

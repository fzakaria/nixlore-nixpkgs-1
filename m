From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixpkgs-vet: lib.fileset.toSource: `root` is a string-like value, but it should be a path instead.
Date: Thu, 12 Jun 2025 15:27:50 +0000
Message-ID: <416175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/416175
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

[nixos@nixos:~/nixpkgs]$ ./ci/nixpkgs-vet.sh master
Using HEAD commit 7ca676a42d58c132abae36847b82e54e4878a8c5
Creating Git worktree for the HEAD commit in /tmp/nix-shell-19054-0/tmp.MB62qzBqsj/merged.. Done
Fetching base branch master to compare against.. a015ccdfde0bac07cd7111393ea567e1ab607eb5
Creating Git worktree for the base branch in /tmp/nix-shell-19054-0/tmp.MB62qzBqsj/base.. Done
Merging base branch into the HEAD commit in /tmp/nix-shell-19054-0/tmp.MB62qzBqsj/merged.. 0463666c070c3c3ee994de8991320f519a4e6107
Running nixpkgs-vet..
error:
       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'nixpkgs-vet'
         whose name attribute is located at /nix/store/cchxjfzih9r992lxnfgmlxkrvcxah7hb-source/pkgs/stdenv/generic/make-derivation.nix:480:13

       … while evaluating attribute 'buildCommand' of derivation 'nixpkgs-vet'
         at /nix/store/cchxjfzih9r992lxnfgmlxkrvcxah7hb-source/pkgs/build-support/trivial-builders/default.nix:80:17:
           79|         enableParallelBuilding = true;
           80|         inherit buildCommand name;
             |                 ^
           81|         passAsFile = [ "buildCommand" ] ++ (derivationArgs.passAsFile or [ ]);

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: lib.fileset.toSource: `root` (/tmp/nix-shell-19054-0/tmp.MB62qzBqsj/base) is a string-like value, but it should be a path instead.
           Paths in strings are not supported by `lib.fileset`, use `lib.sources` or derivations instead.
Cleaning up.. Done

### Steps to reproduce

run ./ci/nixpkgs-vet.sh locally

### Expected behaviour

Evaluted successfully, cleaning up

### Screenshots

![Image](https://github.com/user-attachments/assets/3ec677c0-31fc-45db-92c2-e70a225106da)

### Relevant log output
```console
[nixos@nixos:~/nixpkgs]$ ./ci/nixpkgs-vet.sh master
Using HEAD commit 7ca676a42d58c132abae36847b82e54e4878a8c5
Creating Git worktree for the HEAD commit in /tmp/nix-shell-19183-0/tmp.Y9lrIFnhmh/merged.. Done
Fetching base branch master to compare against.. a015ccdfde0bac07cd7111393ea567e1ab607eb5
Creating Git worktree for the base branch in /tmp/nix-shell-19183-0/tmp.Y9lrIFnhmh/base.. Done
Merging base branch into the HEAD commit in /tmp/nix-shell-19183-0/tmp.Y9lrIFnhmh/merged.. 2205584a8ad9083914754dd6611b8857d7e7e1fb
Running nixpkgs-vet..
error:
       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'nixpkgs-vet'
         whose name attribute is located at /nix/store/cchxjfzih9r992lxnfgmlxkrvcxah7hb-source/pkgs/stdenv/generic/make-derivation.nix:480:13

       … while evaluating attribute 'buildCommand' of derivation 'nixpkgs-vet'
         at /nix/store/cchxjfzih9r992lxnfgmlxkrvcxah7hb-source/pkgs/build-support/trivial-builders/default.nix:80:17:
           79|         enableParallelBuilding = true;
           80|         inherit buildCommand name;
             |                 ^
           81|         passAsFile = [ "buildCommand" ] ++ (derivationArgs.passAsFile or [ ]);

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: lib.fileset.toSource: `root` (/tmp/nix-shell-19183-0/tmp.Y9lrIFnhmh/base) is a string-like value, but it should be a path instead.
           Paths in strings are not supported by `lib.fileset`, use `lib.sources` or derivations instead.
Cleaning up.. Done
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.87.1-microsoft-standard-WSL2, NixOS, 25.11 (Xantusia), 25.11pre811950.3e3afe5174c5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixos, nixos-wsl"`
 - nixpkgs: `/nix/store/58vnacryphyy1jra3g7b5ni5ja5402r2-nixos/nixos`

### Notify maintainers

@lovesegfault @Artturin @edolstra @Mic92 @tomberek @roberth @Ericson2314

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/416175

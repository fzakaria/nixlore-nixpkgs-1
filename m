From: "lalityalamanchili" <lalityalamanchili@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: editline: not building on macOS
Date: Tue, 01 Apr 2025 08:55:31 +0000
Message-ID: <395119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395119
X-GitHub-Login: lalityalamanchili
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

I have a bunch of packages in my nix-darwin configuration: https://github.com/lalit64/dotfiles.git, that use `editline` and `editline` is not building fail.

### Steps to reproduce

Try and build editline on macOS.

### Expected behaviour

I am pretty sure it should build

### Screenshots

_No response_

### Relevant log output

```console
editline> Running phase: unpackPhase
editline> unpacking source archive /nix/store/ng2ljlas55wm30b3yriazqabj9p0pnia-source
editline> source root is source
editline> Running phase: patchPhase
editline> applying patch /nix/store/80jn5n4dvbx01wggsqq04sxdnhyics61-fix-for-home-end-in-tmux.patch
editline> patching file src/editline.c
editline> applying patch /nix/store/qabqcjq9irxx887x1dnj9sk5ci7gxg6i-autoconf-2.72.patch
editline> patching file configure.ac
editline> Hunk #1 succeeded at 83 with fuzz 1 (offset -6 lines).
editline> Hunk #2 succeeded at 94 (offset -6 lines).
editline> applying patch /nix/store/ifc3a9bay8g0p78bcpnkxcm29vp97a0q-alt-left-alt-right-word-navigation.patch
editline> patching file src/editline.c
editline> applying patch /nix/store/qm45krrr5332f0pis8rawn8yqgaqqhkz-editline.patch
editline> patching file src/editline.c
editline> Reversed (or previously applied) patch detected!  Assume -R? [n]
editline> Apply anyway? [n]
editline> Skipping patch.
editline> 3 out of 3 hunks ignored -- saving rejects to file src/editline.c.rej
editline> patching file src/editline.c
editline> Reversed (or previously applied) patch detected!  Assume -R? [n]
editline> Apply anyway? [n]
editline> Skipping patch.
editline> 1 out of 1 hunk ignored -- saving rejects to file src/editline.c.rej
error: builder for '/nix/store/25m2mycza36bxpl56lgrmpklbpmz4ykf-editline-1.17.1.drv' failed with exit code 1;
       last 23 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/ng2ljlas55wm30b3yriazqabj9p0pnia-source
       > source root is source
       > Running phase: patchPhase
       > applying patch /nix/store/80jn5n4dvbx01wggsqq04sxdnhyics61-fix-for-home-end-in-tmux.patch
       > patching file src/editline.c
       > applying patch /nix/store/qabqcjq9irxx887x1dnj9sk5ci7gxg6i-autoconf-2.72.patch
       > patching file configure.ac
       > Hunk #1 succeeded at 83 with fuzz 1 (offset -6 lines).
       > Hunk #2 succeeded at 94 (offset -6 lines).
       > applying patch /nix/store/ifc3a9bay8g0p78bcpnkxcm29vp97a0q-alt-left-alt-right-word-navigation.patch
       > patching file src/editline.c
       > applying patch /nix/store/qm45krrr5332f0pis8rawn8yqgaqqhkz-editline.patch
       > patching file src/editline.c
       > Reversed (or previously applied) patch detected!  Assume -R? [n]
       > Apply anyway? [n]
       > Skipping patch.
       > 3 out of 3 hunks ignored -- saving rejects to file src/editline.c.rej
       > patching file src/editline.c
       > Reversed (or previously applied) patch detected!  Assume -R? [n]
       > Apply anyway? [n]
       > Skipping patch.
       > 1 out of 1 hunk ignored -- saving rejects to file src/editline.c.rej
       For full logs, run 'nix log /nix/store/25m2mycza36bxpl56lgrmpklbpmz4ykf-editline-1.17.1.drv'.
```

### Additional context

Sorry I am new to posting issues on nixpkgs, please ask if there is any more relevant information needed

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.4.0, macOS 15.4`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Lix, like Nix) 2.92.0
System type: aarch64-darwin
Additional system types: x86_64-darwin
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /Users/lalit/.config/nix/nix.conf:/Users/lalit/.nix-profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/lalit/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/8iv6g68lmplnj5036n52dizx5jwm9wc3-lix-2.92.0/share`
 - nixpkgs: `/nix/store/crrwsv142k1vkwdba7q26y73760n4bll-source`

### Are you using nix-darwin?

Yes, I am using nix-darwin.

### Notify maintainers

@oxalica 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/395119

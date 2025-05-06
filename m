From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-prefetch-git: has undeclared dependency on nix-store, nix-hash
Date: Tue, 06 May 2025 00:59:34 +0000
Message-ID: <404527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404527
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

`nix-prefetch-git` will fail if you don't have Nix commands (`nix-store`, `nix-hash`) in the PATH. See for example 

https://github.com/NixOS/nixpkgs/blob/7e742c43624733a8815b08b22c4f68cd963f0869/pkgs/build-support/fetchgit/nix-prefetch-git#L402

I discovered this when accidentally running it in a script where I didn't set the full PATH variable.

### Steps to reproduce

```shell
export PATH=""
/nix/store/h6kfl32a7fdk72mxjbixc69cm6kfwkks-nix-prefetch-git/bin/nix-prefetch-git https://github.com/codedownio/myers-diff.git                                                                                                                                                                                          
```

### Expected behaviour

`nix-prefetch-git` should work on its own and not require extra dependencies to be available.

### Screenshots

_No response_

### Relevant log output

```console
Initialized empty Git repository in /tmp/git-checkout-tmp-JbweHtdt/myers-diff/.git/
remote: Enumerating objects: 86, done.
remote: Counting objects: 100% (86/86), done.
remote: Compressing objects: 100% (62/62), done.
remote: Total 86 (delta 14), reused 55 (delta 8), pack-reused 0 (from 0)
Unpacking objects: 100% (86/86), 560.89 KiB | 3.79 MiB/s, done.
From https://github.com/codedownio/myers-diff
 * branch            HEAD       -> FETCH_HEAD
Switched to a new branch 'fetchgit'
removing `.git'...
/nix/store/h6kfl32a7fdk72mxjbixc69cm6kfwkks-nix-prefetch-git/bin/.nix-prefetch-git-wrapped: line 476: nix-hash: command not found
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.72, NixOS, 24.11 (Vicuna), 24.11pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

### Notify maintainers

@bennofs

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
GitHub: https://github.com/NixOS/nixpkgs/issues/404527

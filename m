From: "DanLipsitt" <DanLipsitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bubblewrap:
Date: Wed, 16 Apr 2025 19:41:33 +0000
Message-ID: <399300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/399300
X-GitHub-Login: DanLipsitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Running an [example](https://github.com/containers/bubblewrap?tab=readme-ov-file#usage) commandline from the project's home page, I get this error
```
bwrap: Creating new namespace failed: Permission denied
```

### Steps to reproduce

```shell
nix run nixpkgs#bubblewrap -- \
    --ro-bind /usr /usr \
    --symlink usr/lib64 /lib64 \
    --proc /proc \
    --dev /dev \
    --unshare-pid \
    --new-session \
    bash
```

### Expected behaviour

A shell should open

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

Some web pages have suggested that the below kernel parameter must equal 1, and it does:
```
$ sysctl kernel.unprivileged_userns_clone
kernel.unprivileged_userns_clone = 1
```

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.0-56-generic, Ubuntu, 24.04.2 LTS (Noble Numbat), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Determinate Nix 3.3.1) 2.28.1`
 - nixpkgs: `/nix/store/0d3h8gi2q46fb4l563h6pginjw2a90r4-source`

### Notify maintainers

@dotlambda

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
GitHub: https://github.com/NixOS/nixpkgs/issues/399300

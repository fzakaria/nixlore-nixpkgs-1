From: "snrubthinks" <snrubthinks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: glew: EGL headers appear to be missing
Date: Wed, 02 Jul 2025 04:26:23 +0000
Message-ID: <421680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/421680
X-GitHub-Login: snrubthinks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

The EGL headers for GLEW appear to be missing, so when trying to compile a program that depends on said headers, I get the following:

`fatal error: GL/eglew.h: No such file or directory`

Checking /nix/store, I can't find this file anywhere.

I'm not sure if the libraries are installed anywhere either as the structure is a bit unclear and I'm not really familiar with glew. 

Looking at the derivation, it seems that EGL is enabled by default, and this included [patch](https://gitlab.archlinux.org/archlinux/packaging/packages/glew/-/blob/ca08ff5d4cd3548a593eb1118d0a84b0c3670349/egl+glx.patch) enables both EGL and GLX. For testing, I tried disabling this patch, but the problem remains.

### Steps to reproduce

- Install glew package
- Attempt to compile a package that depends on it (in this case, with a [devenv.sh](https://devenv.sh) environment)
- Compilation fails due to missing header

### Expected behaviour

Header exists in the store path

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.3-cachyos, NixOS, 25.11 (Xantusia), 25.11.20250622.3958175`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/qvzbwqngs5fbkw5yaph99xzg25aapis0-source`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/421680

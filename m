From: "dgramop" <dgramop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sdcc: fails build on Darwin
Date: Thu, 05 Jun 2025 05:46:26 +0000
Message-ID: <414147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/414147
X-GitHub-Login: dgramop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

# Background
(taken from a comment in the sdcc package)

sdcc 4.5.0 massively rewrote sim/ucsim/Makefile.in, and lost the `.PHONY`
rule in the process. As a result, on macOS (which uses a case-insensitive
filesystem), the INSTALL file keeps the `install` target in the ucsim
directory from running. Nothing else creates the `man` output, causing the
entire build to fail.



### Steps to reproduce

On a Mac/darwin machine, run
```
nix-shell -p sdcc
```


### Expected behaviour

sdcc builds (and a shell opens with sdcc in path)

### Screenshots

_No response_

### Relevant log output

```console
patching script interpreter paths in /nix/store/2wajmsyx394s3nkvvnmd638793b9jcms-sdcc-4.5.0-doc
error: builder for '/nix/store/akxjq642xrxgnicwbxi4796likbhwirq-sdcc-4.5.0.drv' failed to produce output path for output 'man' at '/nix/store/ms03lds5nphnfp8iab1394qx5yl23q5h-sdcc-4.5.0-man'
```

### Additional context

I believe this fails because the man output is not produced by the makefiles on macOS (because a comment in the original sdcc package says this).

My work-around is to overlay sdcc, and remove the buildInput with overrideAttrs

I have a PR open for this, #413537 that does this in the package itself

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.5.0, macOS 15.5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.26.2`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/wj0kj34cwybjhyr3lk2496k8lp03djan-nixpkgs/nixpkgs`

### Are you using nix-darwin?

No, I am not using nix-darwin.

### Notify maintainers

@bjornfor 
@yorickvP 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/414147

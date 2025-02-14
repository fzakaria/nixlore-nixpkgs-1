From: "Ramblurr" <Ramblurr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hxtools: many (most?) tools do not work
Date: Fri, 14 Feb 2025 10:46:42 +0000
Message-ID: <382005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/382005
X-GitHub-Login: Ramblurr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

The hxtools package is improperly packaged. Many of the upstream tools embed the interpreter `/bin/bash` or `/usr/bin/perl`, which do not work on nixos.


### Steps to reproduce

I personally wanted to use `man2html` which is how I discovered this bug. Many other utils seem affected too.

```console
$ nix-shell -p hxtools
$ man2html -h
zsh: /nix/store/mil1y8z3519zdc53ljjygr06chdcmc3k-hxtools-20231224/bin/man2html: bad interpreter: /usr/bin/perl: no such file or directory
$ cwdiff -h
zsh: /nix/store/mil1y8z3519zdc53ljjygr06chdcmc3k-hxtools-20231224/bin/cwdiff: bad interpreter: /bin/bash: no such file or directory
$ fxterm
zsh: /nix/store/mil1y8z3519zdc53ljjygr06chdcmc3k-hxtools-20231224/bin/fxterm: bad interpreter: /bin/bash: no such file or directory
$ gpsh
zsh: /nix/store/mil1y8z3519zdc53ljjygr06chdcmc3k-hxtools-20231224/bin/gpsh: bad interpreter: /usr/bin/perl: no such file or directory
$ qtar -h
zsh: /nix/store/mil1y8z3519zdc53ljjygr06chdcmc3k-hxtools-20231224/bin/qtar: bad interpreter: /usr/bin/perl: no such file or director
```

### Expected behaviour

the tools should work

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata


 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.12, NixOS, 25.05 (Warbler), 25.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/j33wzkzndh41cyyy7i18bqm1srlv84cq-source`

### Notify maintainers

@meator @zimward 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/382005

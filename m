From: "zh4ngx" <zh4ngx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: beeper: deskop entry not correctly copied
Date: Fri, 18 Apr 2025 22:59:26 +0000
Message-ID: <399878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/399878
X-GitHub-Login: zh4ngx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

In my last PR #395624 I moved the `postExtract` script into the `wrapType2` but I'm still referencing the `.desktop` file from `appimageContents`, which no longer run `substituteInPlace $out/beepertexts.desktop --replace-fail "AppRun" "beeper"` in the `postExtract`.

Simplest solution is to restore the original `postExtract` under `extract` with the `substituteInPlace`. This falls in line with existing patterns and also makes `beeper` a great demonstration of how to use `postExtract` in 2 different scenarios.

### Steps to reproduce

1. Checkout out commit 18130a4a5ba899b81412ed35acb83a9b19186d5c
2. Attempt to build
3. Note that the desktop entry copied is not the one extracted and modified

### Expected behaviour

Desktop entry should be the one modified in postExtract

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

```
this path will be fetched (0.02 MiB download, 0.06 MiB unpacked):
  /nix/store/plgd01gl1wvxyaxw2iafcr739s5icrsf-stdenv-linux
copying path '/nix/store/plgd01gl1wvxyaxw2iafcr739s5icrsf-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.2, NixOS, 25.05 (Warbler), 25.05.20250417.6a98207`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.1`
 - nixpkgs: `/nix/store/mjrm2xjamyp21r5r8ifs2xddfghbjzg4-source`
 - ```

### Notify maintainers

@zh4ngx (pinging myself)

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
GitHub: https://github.com/NixOS/nixpkgs/issues/399878

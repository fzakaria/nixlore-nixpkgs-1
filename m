From: "ettom" <ettom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: patool: compression utilities not included
Date: Tue, 14 Jan 2025 02:28:33 +0000
Message-ID: <373607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373607
X-GitHub-Login: ettom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Some of the compression utilities declared in `compression-utilities` don't work in a pure environment. From a quick look, it seems like the postPatch phase is outdated, the patool 1.12 package works fine. Also note that `zstd` and many other formats that patool supports are missing completely from `compression-utilities`.

### Steps to reproduce

```
nix-shell --pure -p patool -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/nixpkgs-unstable.tar.gz --run "patool create test.7z /bin/sh"
```
Repeat for `test.zpaq`, `test.rar`, `test.lzip`. `test.gz` and others work fine though, not sure why that is. 

### Expected behaviour

All the utilities in `compression-utilities` work in a pure environment.

### Screenshots

_No response_

### Relevant log output

_No response_

### Additional context

_No response_

### System metadata

 ```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.71, NixOS, 24.11 (Vicuna), 24.11.20250110.1dab772`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `""`
 - nixpkgs: `/nix/store/ynjyhwksmz6rxipx3r0h8gyj42lvd4ak-source`
 ```

### Notify maintainers

@marius851000
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [X] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [X] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/373607

From: "yshui" <yshui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fontconfig: drop `--with-arch` or build with meson
Date: Thu, 29 May 2025 22:27:52 +0000
Message-ID: <412189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412189
X-GitHub-Login: yshui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

Please select a version.

### Describe the bug

the `--with-config` configure flags changes how the fontconfig caches are named. on nixos the names end with `-x86_64.cache-9`, which is different from most other distros. they normally have `-le64.cache-9`.

the result is some application cannot find fontconfig cache, because they are looking for `-le64.cache-9`. most notably, chromium and other chromium based browsers have this problem. i assume it's because they bundle their own fontconfig libraries.

further more, the new meson build system added in ~2.14 doesn't have this option anymore.

### Steps to reproduce

- Run chromium under strace 
- Observe it trying to read fc cache ending in `-le64.cache-9`

### Expected behaviour

NixOS should build cache ending in `-le64.cache-9`

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.7-zen2, NixOS, 25.11 (Xantusia), 25.11.19700101.dirty`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.29.0pre20250421_e8104f2`
 - channels(root): `"nixos"`
 - channels(shui): `"nixgl, nixpkgs"`
 - nixpkgs: `/nix/store/gnrhrrhi76i55glqdix2157ivvmr6cs1-source`

### Notify maintainers

@jtojnar 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/412189

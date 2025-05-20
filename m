From: "Jaculabilis" <Jaculabilis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: using lib.systems.inspect for meta.platforms leads to non-standard eval result
Date: Tue, 20 May 2025 18:07:27 +0000
Message-ID: <409141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409141
X-GitHub-Login: Jaculabilis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

The `meta.platforms` attribute of `libsForQt5.qt5.qtwebengine` does not contain expected values. Instead of a list of strings such as `"x86_64-linux"`, it contains structured data like `{"cpu":{"bits":32,"family":"x86"},"kernel":{"families":{"bsd":{"_type":"exec-format","name":"bsd"}}}}`.

### Steps to reproduce

The following should be sufficient:
```
nix eval --json github:nixos/nixpkgs#legacyPackages.x86_64-linux.libsForQt5.qt5.qtwebengine.meta.platforms
```

### Expected behaviour

meta.platforms should be a list of strings of platform doubles.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

[nixpkgs documentation for pkgs](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes) does not specify the expected value of `meta.platforms` and points to the [nixpkgs manual](https://nixos.org/nixpkgs/manual/#sec-standard-meta-attributes) for further information on meta attributes. The manual does not specify an exact format, merely describing it as

> The list of Nix platform types on which the package is supported.

but it points to [`lib.platforms`](https://github.com/NixOS/nixpkgs/blob/master/lib/systems/doubles.nix) for default lists, and all the defaults there are string doubles.

[qtwebengine](https://github.com/NixOS/nixpkgs/blob/nixos-24.11/pkgs/development/libraries/qt-5/modules/qtwebengine.nix#L394-L409) defines its platforms dynamically based on some predicates. There doesn't appear to be a comment indicating that this nonstandard format is intentional.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.87, NixOS, 24.11 (Vicuna), 24.11.20250430.3e362ce`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.14`
 - nixpkgs: `/nix/store/zvcm4381s5n5ln759jvfbzqypk7wq0k2-source`

### Notify maintainers

@matthewbauer 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/409141

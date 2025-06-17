From: "nwns" <nwns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/pam: no way to set rounds option
Date: Tue, 17 Jun 2025 04:11:41 +0000
Message-ID: <417428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417428
X-GitHub-Login: nwns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

There does not appear to to be a way to set the rounds option on PAM passwd modules so that changed passwords can be set to an appropriate difficulty level for the host which is an important part of configuring modern crypt variants such as yescrypt.

### Steps to reproduce

Notice that security.pam.services.<name>.* does not contain a `rounds` option.  Searching https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/security/pam.nix does not show a rounds option mentioned.

### Expected behaviour

To be able to set passwd's rounds option to an appropriate value for the host.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

There is a stackoverflow answer that addresses this, [How do I append text to a /etc/… configuration file in NixOS?](https://stackoverflow.com/a/47041843), but that seems potentially quite error prone for a setting that should be applied to every system.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.31, NixOS, 25.11 (Xantusia), 25.11.20250531.910796c`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `not found`

### Notify maintainers

@Majiir

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/417428

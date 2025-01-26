From: "t184256" <t184256@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rpm: /nix/ path leaked into macros
Date: Sun, 26 Jan 2025 19:22:14 +0000
Message-ID: <377078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/377078
X-GitHub-Login: t184256
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Since the last update, rpm has `/nix/store/...-rpm` leaked in macros, most notably `%{_var}`, making it unusable since it cannot write there.

Previously, it was built with `"--localstatedir=/var"` (cc @baloo).

### Steps to reproduce

```
$ nix build --no-link --print-out-paths 'nixpkgs#rpm'
/nix/store/8xn54sqy5d4fsb9qq4zcc9by0s57b17p-rpm-4.20.0-man
/nix/store/njhnkmz59yq9d8qg144c76j0mp2hgh71-rpm-4.20.0
$ grep %_var result/lib/rpm/macros
%_var                   /nix/store/njhnkmz59yq9d8qg144c76j0mp2hgh71-rpm-4.20.0/var
$ grep %_prefix result/lib/rpm/macros
%_prefix                /nix/store/njhnkmz59yq9d8qg144c76j0mp2hgh71-rpm-4.20.0
```

### Expected behaviour

dnf5 is supposed to be usable for installing RPM-based systems

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.72, NixOS, 25.05 (Warbler), 25.05.20250123.1809387`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - nixpkgs: `/nix/store/916h23csy7pdj1ylxy9f02zgx4f6zb9s-source`

### Notify maintainers

@copumpkin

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
GitHub: https://github.com/NixOS/nixpkgs/issues/377078

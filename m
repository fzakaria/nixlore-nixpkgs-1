From: "NoRePercussions" <NoRePercussions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/actual: doesn't explicitly create user
Date: Sun, 22 Jun 2025 04:11:46 +0000
Message-ID: <418907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418907
X-GitHub-Login: NoRePercussions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

Please select a version.

### Describe the bug

At no point in the module is the user `actual:actual` explicitly created.

https://github.com/NixOS/nixpkgs/blob/b2485d56967598da068b5a6946dadda8bfcbcd37/nixos/modules/services/web-apps/actual.nix

### Steps to reproduce

1. Somewhere in config, set `services.actual.enable = true`
2. Elsewhere before the service runs, use the actual user. For example, as the owner of an impermanence directory.
3. The user cannot be referenced because it does not exist yet.

The fix is to add to the config:
```
  users.groups."actual" = {};
  users.users."actual" = {
    group = "actual";
    isSystemUser = true;
  };
```

### Expected behaviour

The user and group should be created when the module is used.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

- system: `"aarch64-linux"`
 - host os: `Linux 6.12.30-hardened1, NixOS, 25.11 (Xantusia), 25.11.20250619.08f2208`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source`


### Notify maintainers

@oddlama @PatrickDaG 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/418907

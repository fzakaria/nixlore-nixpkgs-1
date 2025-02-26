From: "brumik" <brumik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/services.mealie: Unstable mealie fails to start up with alembic path missing
Date: Wed, 26 Feb 2025 14:41:09 +0000
Message-ID: <385271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385271
X-GitHub-Login: brumik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

```
services.mealie.enable = true;
services.mealie.package = pkgs.unstable.mealie;
```

When starting the system service the `init_db.py:107` throws an error:
`raise Exception("Provided alembic config path doesn't exist")`.

### Steps to reproduce

1. Enable mealie on unstable.
2. Rebuild and see the error in the journal or systemctl.

### Expected behaviour

The service should successfully start up.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

The mealie in latest stable is fairly old (1.23). The jump to unstable (2.6) is huge, but necessary for new features. 

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.68, NixOS, 24.05 (Uakari), 24.05.20241230.b134951`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - nixpkgs: `/nix/store/lv9bmgm6v1wc3fiz00v29gi4rk13ja6l-source`

### Notify maintainers

@litchipi @anoadragon453 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/385271

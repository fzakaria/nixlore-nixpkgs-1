From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/gitlab: databaseCreateLocally = false fails postgres version check
Date: Thu, 12 Jun 2025 01:32:44 +0000
Message-ID: <416009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/416009
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Setting `services.gitlab.databaseCreateLocally = false` will cause the minimum version check for PostgreSQL to throw the exception. This is because the logic of this default:

```nix
  postgresqlPackage =
    if config.services.postgresql.enable then
      config.services.postgresql.package
    else
      pkgs.postgresql_14;
```

is choosing a version that is too low, despite the version of PostgreSQL living elsewhere and this package having no impact on it.

### Steps to reproduce

```nix
services = {
  gitlab = {
    enable = true;
    databaseCreateLocally = false;
  };
};
```

### Expected behaviour

If the database is set remotely, the version in nixpkgs is immaterial

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

@ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.32, NixOS, 25.11 (Xantusia), 25.11.20250607.3e3afe5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/syvnmj3hhckkbncm94kfkbl76qsdqqj3-source`


### Notify maintainers

@yayayayaka 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/416009

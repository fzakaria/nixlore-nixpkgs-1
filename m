From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/zitadel: initialization requires admin credentials to create database/role
Date: Fri, 28 Mar 2025 00:49:40 +0000
Message-ID: <393873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393873
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Zitadel's module [forces](https://github.com/NixOS/nixpkgs/blob/698214a32beb4f4c8e3942372c694f40848b360d/nixos/modules/services/web-apps/zitadel.nix#L223) `start-from-init` thus requiring admin credentials for Postgres to create a database and role. In my opinion this should be handled by something like `services.postgresql.{ensureDatabases,ensureUsers}` by default.

### Steps to reproduce

1) Enable the service without providing admin credentials for Postgres and using `services.postgresql.{ensureDatabases,ensureUsers}`.
2) Catch an error in database/role creation.

### Expected behaviour

No admin credentials for Postgres need to be passed. This means that Zitadel only uses already existing database and role to work with Postgres.

### Screenshots

_No response_

### Relevant log output

_No response_

### Additional context

This can be potentially fixed by using `start-from-setup` as per [this upstream issue](https://github.com/zitadel/zitadel/issues/5744#issuecomment-1641998578), or by making the `script` string easily overridible. I guess there also must be some kind of compatibility measure for the current implementation, for instance checking whether `Database.postgres.Admin.Username` is set or not.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.6, NixOS, 25.05 (Warbler), 25.05.20250322.0740f6f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/5bshdizjcs9agk532fy4373kl7gbn9cr-source`

### Notify maintainers

There are no maintainers for this module :(

@nrabulinski (package maintainer)
@Sorixelle (module creator)

I'm also adding “good-first-bug” here in case anyone new to Nixpkgs modules would want to tackle this.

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
GitHub: https://github.com/NixOS/nixpkgs/issues/393873

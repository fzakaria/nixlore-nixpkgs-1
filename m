From: "tminich" <tminich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: php84: Fails to connect to mysql
Date: Thu, 06 Feb 2025 15:03:38 +0000
Message-ID: <379852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379852
X-GitHub-Login: tminich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

It seems like there is something wrong with the mysql php modules. Both mysqli and PDO fail with `The server requested authentication method unknown to the client [caching_sha2_password].`, which is the current default method for mysql 8.

```
> $p = new PDO("mysql:dbname=app;host=127.0.0.1;port=9003", "app", "app")

   PDOException  SQLSTATE[HY000] [2054] The server requested authentication method unknown to the client [caching_sha2_password].

> $t = mysqli_connect("127.0.0.1", "app", "app", "app", 9003)

   mysqli_sql_exception  The server requested authentication method unknown to the client [caching_sha2_password].
```

### Steps to reproduce

- Install php84
- Try to connect to a mysql 8 server using php

### Expected behaviour

Connection works like it does for php83

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.167.4-microsoft-standard-WSL2, NixOS, 25.05 (Warbler), 25.05.20250204.799ba5b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"nixos-24.05, nixos-wsl"`
 - nixpkgs: `/nix/store/k8nkf470zpidpa5nh76lh2x6rxfzpwa4-source`
```

### Notify maintainers

@aanderse 
@drupol 
@Ma27 
@piotrkwiecinski 
@talyz 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/379852

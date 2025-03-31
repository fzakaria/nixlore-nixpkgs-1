From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/postgresql: incompatible with tablespace usage
Date: Mon, 31 Mar 2025 22:26:52 +0000
Message-ID: <395029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395029
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

Currently the hardening performed by `postgresql.service` disallows any directories outside of the `services.postgresql.dataDir` to be written to. This means that any database referring to tablespaces outside of `dataDir` (noting that placing tablespaces inside of `dataDir` is discouraged by upstream) will crash at connect-time with the confusing error:
```
$ sudo -u postgres psql  testdb
psql: error: connection to server on socket "/run/postgresql/.s.PGSQL.5432" failed: FATAL:  could not open file "pg_tblspc/6389756/PG_14_202107181/16566/2662": Read-only file system
```


### Steps to reproduce

Something like the following:

1. `psql -e "CREATE DATABASE test_db;"`
1. `psql -e "CREATE TABLESPACE test_ts LOCATION '/tmp/test_ts';"`
1. `psql test_db -e "CREATE TABLE foo(i int) TABLESPACE test_ts;`


### Expected behaviour

The database works.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.74, NixOS, 24.11 (Vicuna), 24.11.20250209.a661819`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/zijr81hldjj6a2x75r5kbcngqz0sfqs5-source`


### Notify maintainers

@ma27 @wolfgangwalther 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/395029

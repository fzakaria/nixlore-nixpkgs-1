From: "bct" <bct@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/borgmatic: postgres backup fails with `pg_dumpall: unrecognized option '--format`
Date: Thu, 29 May 2025 15:25:47 +0000
Message-ID: <412113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412113
X-GitHub-Login: bct
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

The borgmatic NixOS module configures borgmatic to use `pg_dumpall` for `postgresql_databases` entries with `name == "all"`.

This does not work when the `postgresql_databases` entry has `format` set.

### Steps to reproduce

Set up borgmatic like this:

```nix
services.borgmatic.settings.postgresql_databases = [
  {
    name = "all";

    # dump each database to a separate file.
    format = "custom";
  }
];
```

Run borgmatic.

### Expected behaviour

The database backup succeeds, with each database backed up to an individual file.

### Screenshots

_No response_

### Relevant log output

```console
May 29 01:02:22 db sudo[4375]:     root : PWD=/ ; USER=postgres ; COMMAND=/nix/store/jv81ci303qlq69qvqzlh7810m1mpjx0c-postgresql-15.13/bin/pg_dumpall --no-password --clean --if-exists --username postgres --format custom postgres
May 29 01:02:23 db borgmatic[4333]: ERROR /nix/store/jv81ci303qlq69qvqzlh7810m1mpjx0c-postgresql-15.13/bin/pg_dumpall: unrecognized option '--format'
May 29 01:02:23 db borgmatic[4333]: ERROR pg_dumpall: hint: Try "pg_dumpall --help" for more information.
```

### Additional context

Looking at [the upstream code][]:

- if the database name is `all` and `format` is not set, `pg_dumpall` is used
- if the database name is `all` and `format` is set, `pg_dump` is used (looping over the full list of databases) 
- otherwise `pg_dump` is used on a single database

The NixOS module is incorrectly setting `pg_dump_command` to `pg_dumpall` in the second case.

[the upstream code]: https://github.com/borgmatic-collective/borgmatic/blob/8e8d9e62673edd868e033a00a20ea44cf93706ff/borgmatic/hooks/data_source/postgresql.py#L79-L80

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.83, NixOS, 25.05 (Warbler), 25.05.20250522.55d1f92`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/2g8wdl6qgkpk9dhj9rir7zkf9nxnjqzw-source`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/412113

From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/postgresql: improve local peer authentication with default map
Date: Mon, 05 May 2025 08:55:29 +0000
Message-ID: <404315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404315
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows to easily map allowed database roles to system users.

Background: As mentioned elsewhere, I'm currently adding a NixOS module for pgBackRest. I'll need to give pgBackRest superuser access to the local PostgreSQL cluster. To do so, I have 3 different options:
- Run pgBackRest as the `postgres` system user. This is not satisfying, because it would have write access on the filesystem level, which is discouraged. Read-only should be enough.
- Add a `pgbackrest` database role matching the `pgbackrest` system user. This quickly leads to #346886 during recovery and #403645 to solve it... and we're not sure whether we want to do that.
- Add a map between the `pgbackrest` system and the `postgres` database user. To do that, I would need to modify the `authentication` / `pg_hba.conf` part via pgbackrest's module. This is annoying, because it might lead to conflicts with user defined rules.

It's better to use a map for local peer authentication by default, which can then be easily extended upon by lines in `identMap`.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [x] aarch64-linux
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/404315
base-commit: 839f5b328c3578698c2614f4a2660609217b1bcb

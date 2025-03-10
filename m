From: "eliasvasylenko" <eliasvasylenko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/immich: Specifying postgres port for unix socket does not work
Date: Mon, 10 Mar 2025 20:48:56 +0000
Message-ID: <388806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/388806
X-GitHub-Login: eliasvasylenko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Support was added here for specifying database port https://github.com/NixOS/nixpkgs/pull/345094

This appears to correctly set the DB_URL env var for the immich service itself, and presumably this all works for remote postgres connections per the above PR.

However for local connections via unix domain socket this is broken, because the postgres service has this ExecStartPost script attached which calls psql, and the port is NOT specified in this context: https://github.com/NixOS/nixpkgs/blob/71232d9b9ac2a0c999ce7a255a2d59bb8959a834/nixos/modules/services/web-apps/immich.nix#L249-L270

I also am wondering, should the attachment of this script to `systemd.services.postgresql.serviceConfig` be guarded by `mkIf cfg.database.enable` like the `services.postgresql` setup is?

### Steps to reproduce

Configure immich, and configure `services.postgresql.settings.port` to a non-standard port.

### Expected behaviour

Immich should connect to to postgres!

### Screenshots

_No response_

### Relevant log output

```console
`psql: error: connection to server on socket "/run/postgresql/.s.PGSQL.5432" failed: No such file or directory`
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.4, NixOS, 25.05 (Warbler), 25.05.20250224.0196c01`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.25.0pre20241101_2e5759e3`
 - nixpkgs: `/nix/store/593xvgv994xlkm5mb7w4p1xxnzrs9wv6-source`

### Notify maintainers

@jvanbruegge 
@leona-ya 
@dotlambda 

Also attached dotlambda as a frequent contributor, and @leona-ya as a contributor of a related feature. Please excuse any unwanted pings!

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
GitHub: https://github.com/NixOS/nixpkgs/issues/388806

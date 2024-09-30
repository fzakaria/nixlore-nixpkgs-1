From: "melvyn2" <melvyn2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Seafile: allow non-local MySQL installations
Date: Mon, 30 Sep 2024 22:00:59 +0000
Message-ID: <345603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345603
X-GitHub-Login: melvyn2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The current `services.seafile` module enables and connects to a MySQL (mariaDB) server on the host.
However, it should also support connecting to a remote MySQL instance instead,

### Steps To Reproduce
Steps to reproduce the behavior:
1. Enable the seafile module
2. Note that the mariaDB server started and cannot be disabled without breaking seafile

### Expected behavior
The module provides configuration options to select and authenticate to a remote database,
and doesn't enable the local mariaDB instance if these are enabled.

### Additional context
Seafile used to use a local SQLite database which had no options to connect to a remote database.
As part of the migration to MySQL in #318727, no options for remote connections were added,
due to the complexity of handling these options for the 3 services which require them
(in different formats), as well as the difficulty of properly passing secrets (MySQL passwords)
to each service.
A work-in-progress patch to add this functionality was posted in https://github.com/NixOS/nixpkgs/pull/318727#issuecomment-2380324237

### Notify maintainers
@greizgh @schmittlauch

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/345603

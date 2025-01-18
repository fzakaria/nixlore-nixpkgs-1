From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: postgresql module: allow initialization script for databases
Date: Sat, 18 Jan 2025 16:30:20 +0000
Message-ID: <374843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374843
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Description

There exists a nixos option [services.postgresql.initialScript](https://search.nixos.org/options?channel=unstable&show=services.postgresql.initialScript&from=0&size=50&sort=relevance&type=packages&query=services.postgresql.) which allows to execute a sql script just after the cluster creation.

This option is very handy, but cannot be used in conjunction with `ensureDatabases` to initialize the db schema, because the database creation happens after its execution.

It would be handy to propose the same mechanism, but per database, so that they can be init properly.

# Proposed solution

- change ensureDatabases to be a list of databaseClauses containing the `initialScript` property.

The problem I see : this is actually a breaking change, so I'm not sure how feasible this is. 

# workaround

The current workaround is to completely ignore user and database options, and do all the creations manually in the general `initialScript`.

---

@ma27 @wolfgangwalther what do you think of this idea?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/374843

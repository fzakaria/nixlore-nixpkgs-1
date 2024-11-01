From: "sgbeal" <sgbeal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sqlite: 3.48 will break some assumptions in the package definition
Date: Fri, 01 Nov 2024 07:15:10 +0000
Message-ID: <352802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352802
X-GitHub-Login: sgbeal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

This is NOT a current build failure but is a report of a PENDING build failure for:

https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/sqlite/default.nix

The SQLite project is in the process of swapping out its build system and is poking around in downstream build scripts (like yours) to assist folks in proactively adapting their build scripts for any required changes.

Your SQLite build script performs a `sed` on libtool-specific files, and that part will fail with any version built from the current trunk (including the pending 3.48).

Insofar as my eyes can tell (as one of the folks causing this disruption!), that's the only tweak your build script will need. The rest of it looks to be unproblematic. That said:

It's also possible that the downloable's name will change - that's not yet been decided. If it will be renamed, i'll be sure to report the new naming convention back here.

We welcome questions and reports (problem or success!) about this transition in the SQLite forum:

https://sqlite.org/forum/

---
GitHub: https://github.com/NixOS/nixpkgs/issues/352802

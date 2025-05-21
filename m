From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/meilisearch: choose package based on `stateVersion`
Date: Wed, 21 May 2025 08:14:01 +0000
Message-ID: <409328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409328
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After updating from NixOS 24.11 to 25.05, meilisearch fails to start because we only keep one version of meilisearch in nixpkgs. As updates of meilisearch can't be done seamlessly and require action from the user to migrate the data, we should keep multiple versions of meilisearch and select the appropriate one based on `system.stateVersion`, e.g., `meilisearch_1_14` (or simply `meilisearch`) for `versionAtLeast config.system.stateVersion "25.05"` and `meilisearch_1_11` otherwise (similar to [what we're doing for postgresql](https://github.com/NixOS/nixpkgs/blob/89d5efb5896215846ad3edabdf1303a1b7f58a84/nixos/modules/services/databases/postgresql.nix#L658-L672)).

As dumpless upgrades will be supported in the future, this might only need to distinguish between 24.11 and 25.05, and we could remove it again further down the line (and the `meilisearch_1_11` package along with it).

Maintainers (of package and module): @happysalada @bbenno @Br1ght0ne

---
GitHub: https://github.com/NixOS/nixpkgs/issues/409328

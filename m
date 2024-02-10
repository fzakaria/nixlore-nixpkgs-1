From: "Robin Appelman" <robin@icewind.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] add ensureDBOwnership to documentation and changelog
Date: Sat, 10 Feb 2024 14:30:02 +0000
Message-ID: <287788.patch.59aabe88c77b@nixpkgs.nixlore.dev>
In-Reply-To: <287788@nixpkgs.nixlore.dev>
References: <287788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287788/commits/59aabe88c77b7071e1627b82404086f03fdb7dba
X-GitHub-Login: icewind1991
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2405.section.md | 2 ++
 nixos/modules/services/databases/postgresql.md    | 3 +++
 2 files changed, 5 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
index 065b0101691f..4a3d59300b18 100644
--- a/nixos/doc/manual/release-notes/rl-2405.section.md
+++ b/nixos/doc/manual/release-notes/rl-2405.section.md
@@ -529,6 +529,8 @@ The pre-existing [services.ankisyncd](#opt-services.ankisyncd.enable) has been m
 
 - `services.soju` now has a wrapper for the `sojuctl` command, pointed at the service config file. It also has the new option `adminSocket.enable`, which creates a unix admin socket at `/run/soju/admin`.
 
+- `services.postgresql.ensureUsers.*.ensureDBOwnership` now accepts a list of database names of which to set the owner besides setting it to `true` to set the owner of the database with the same name as the owner.
+
 - Gitea 1.21 upgrade has several breaking changes, including:
   - Custom themes and other assets that were previously stored in `custom/public/*` now belong in `custom/public/assets/*`
   - New instances of Gitea using MySQL now ignore the `[database].CHARSET` config option and always use the `utf8mb4` charset, existing instances should migrate via the `gitea doctor convert` CLI command.
diff --git a/nixos/modules/services/databases/postgresql.md b/nixos/modules/services/databases/postgresql.md
index 8a587832cd8c..08fbfdf529ba 100644
--- a/nixos/modules/services/databases/postgresql.md
+++ b/nixos/modules/services/databases/postgresql.md
@@ -69,6 +69,9 @@ postgres by default will accept a passwordless connection via unix
 domain socket. This makes it possible to run many postgres-backed
 services without creating any database secrets at all
 
+Additionally, you can assign `services.postgresql.ensureUsers.*.ensureDBOwnership`
+to a list of database names of which to set the database ownership.
+
 ### Assigning extra permissions {#module-services-postgres-initializing-extra-permissions}
 
 For many cases, it will be enough to have the database user be the

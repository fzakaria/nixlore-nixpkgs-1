From: "Gregor Giesen" <gregor@giesen.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pg-semver: init at 0.40.0
Date: Tue, 10 Sep 2024 13:31:06 +0000
Message-ID: <341014.patch.60533972eca4@nixpkgs.nixlore.dev>
In-Reply-To: <341014@nixpkgs.nixlore.dev>
References: <341014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341014/commits/60533972eca4c49131f1fbfc98b0ced4ada5c6b4
X-GitHub-Login: grgi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

release notes: https://github.com/theory/pg-semver/blob/main/Changes
---
 pkgs/servers/sql/postgresql/ext/default.nix   |  2 +
 pkgs/servers/sql/postgresql/ext/pg-semver.nix | 37 +++++++++++++++++++
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/servers/sql/postgresql/ext/pg-semver.nix

diff --git a/pkgs/servers/sql/postgresql/ext/default.nix b/pkgs/servers/sql/postgresql/ext/default.nix
index 03ccb6ae531d..30cd54914119 100644
--- a/pkgs/servers/sql/postgresql/ext/default.nix
+++ b/pkgs/servers/sql/postgresql/ext/default.nix
@@ -72,6 +72,8 @@ in {
 
     pg_net = super.callPackage ./pg_net.nix { };
 
+    pg-semver = super.callPackage ./pg-semver.nix { };
+
     pgtap = super.callPackage ./pgtap.nix { };
 
     smlar = super.callPackage ./smlar.nix { };
diff --git a/pkgs/servers/sql/postgresql/ext/pg-semver.nix b/pkgs/servers/sql/postgresql/ext/pg-semver.nix
new file mode 100644
index 000000000000..50f48fb3172d
--- /dev/null
+++ b/pkgs/servers/sql/postgresql/ext/pg-semver.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  fetchFromGitHub,
+  postgresql,
+  postgresqlTestExtension,
+  testers,
+  buildPostgresqlExtension,
+}:
+
+buildPostgresqlExtension (finalAttrs: {
+  pname = "pg-semver";
+  version = "0.40.0";
+
+  src = fetchFromGitHub {
+    owner = "theory";
+    repo = "pg-semver";
+    rev = "refs/tags/v${finalAttrs.version}";
+    hash = "sha256-9f+QuGupjTUK3cQk7DFDrL7MOIwDE9SAUyVZ9RfrdDM=";
+  };
+
+  passthru.tests = {
+    version = testers.testVersion { package = finalAttrs.finalPackage; };
+    extension = postgresqlTestExtension {
+      inherit (finalAttrs) finalPackage;
+      sql = "CREATE EXTENSION semver;";
+    };
+  };
+
+  meta = {
+    description = "Semantic version data type for PostgreSQL";
+    homepage = "https://github.com/theory/pg-semver";
+    changelog = "https://github.com/theory/pg-semver/blob/main/Changes";
+    maintainers = with lib.maintainers; [ grgi ];
+    inherit (postgresql.meta) platforms;
+    license = lib.licenses.postgresql;
+  };
+})

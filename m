From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] postgresqlPackages.pg_byteamagic: init at 0.2.4
Date: Fri, 07 Mar 2025 14:50:20 +0000
Message-ID: <387925.patch.8245129d32cc@nixpkgs.nixlore.dev>
In-Reply-To: <387925@nixpkgs.nixlore.dev>
References: <387925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387925/commits/8245129d32cc6c0f40f6a4bd560a850443953c35
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/ext/default.nix   |  2 +
 .../sql/postgresql/ext/pg_byteamagic.nix      | 43 +++++++++++++++++++
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/servers/sql/postgresql/ext/pg_byteamagic.nix

diff --git a/pkgs/servers/sql/postgresql/ext/default.nix b/pkgs/servers/sql/postgresql/ext/default.nix
index 12793d40c49d..7234d9c0580e 100644
--- a/pkgs/servers/sql/postgresql/ext/default.nix
+++ b/pkgs/servers/sql/postgresql/ext/default.nix
@@ -24,6 +24,8 @@ in {
 
     pg_auto_failover = super.callPackage ./pg_auto_failover.nix { };
 
+    pg_byteamagic = super.callPackage ./pg_byteamagic.nix { };
+
     pg_bigm = super.callPackage ./pg_bigm.nix { };
 
     pg_ed25519 = super.callPackage ./pg_ed25519.nix { };
diff --git a/pkgs/servers/sql/postgresql/ext/pg_byteamagic.nix b/pkgs/servers/sql/postgresql/ext/pg_byteamagic.nix
new file mode 100644
index 000000000000..1fdc86a7e9a2
--- /dev/null
+++ b/pkgs/servers/sql/postgresql/ext/pg_byteamagic.nix
@@ -0,0 +1,43 @@
+{
+  buildPostgresqlExtension,
+  fetchFromGitHub,
+  file,
+  lib,
+  postgresql,
+  postgresqlTestExtension,
+}:
+
+buildPostgresqlExtension (finalAttrs: {
+  pname = "pg_byteamagic";
+  version = "0.2.4";
+
+  src = fetchFromGitHub {
+    owner = "nmandery";
+    repo = "pg_byteamagic";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-0RRElMMVUm3cXLI7G3SkIVr8yA/Rk3gBsgXG+EFU3CI=";
+  };
+
+  buildInputs = [
+    file
+  ];
+
+  passthru.tests = {
+    extension = postgresqlTestExtension {
+      inherit (finalAttrs) finalPackage;
+      sql = ''
+        CREATE EXTENSION byteamagic;
+        SELECT byteamagic_mime('test');
+      '';
+    };
+  };
+
+  meta = {
+    description = "PostgreSQL extension to determinate the filetypes of bytea BLOBs";
+    homepage = "https://github.com/nmandery/pg_byteamagic";
+    changelog = "https://raw.githubusercontent.com/nmandery/pg_byteamagic/refs/tags/v${finalAttrs.version}/Changes";
+    license = lib.licenses.bsd2WithViews;
+    maintainers = lib.teams.apm.members;
+    platforms = postgresql.meta.platforms;
+  };
+})

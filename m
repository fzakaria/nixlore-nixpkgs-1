From: "Ben Chand" <benchand1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pg_tle: init at v1.4.0
Date: Fri, 07 Mar 2025 10:42:45 +0000
Message-ID: <387868.patch.e7982b8195d0@nixpkgs.nixlore.dev>
In-Reply-To: <387868@nixpkgs.nixlore.dev>
References: <387868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387868/commits/e7982b8195d0902affe64ab7b08a4c560726490c
X-GitHub-Login: BenChand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/ext/default.nix |  2 ++
 pkgs/servers/sql/postgresql/ext/pg_tle.nix  | 29 +++++++++++++++++++++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/servers/sql/postgresql/ext/pg_tle.nix

diff --git a/pkgs/servers/sql/postgresql/ext/default.nix b/pkgs/servers/sql/postgresql/ext/default.nix
index 12793d40c49d..a00dc781d4f6 100644
--- a/pkgs/servers/sql/postgresql/ext/default.nix
+++ b/pkgs/servers/sql/postgresql/ext/default.nix
@@ -68,6 +68,8 @@ in {
 
     pg_cron = super.callPackage ./pg_cron.nix { };
 
+    pg_tle = super.callPackage ./pg_tle.nix { };
+
     pg_topn = super.callPackage ./pg_topn.nix { };
 
     pg_net = super.callPackage ./pg_net.nix { };
diff --git a/pkgs/servers/sql/postgresql/ext/pg_tle.nix b/pkgs/servers/sql/postgresql/ext/pg_tle.nix
new file mode 100644
index 000000000000..299771b12769
--- /dev/null
+++ b/pkgs/servers/sql/postgresql/ext/pg_tle.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  fetchFromGitHub,
+  postgresql,
+  buildPostgresqlExtension,
+}:
+
+buildPostgresqlExtension rec {
+  pname = "pg_tle";
+  version = "1.4.0";
+
+  src = fetchFromGitHub {
+    owner = "aws";
+    repo = "pg_tle";
+    tag = "v${version}";
+    hash = "sha256-crxj5R9jblIv0h8lpqddAoYe2UqgUlnvbOajKTzVces=";
+  };
+
+  buildInputs = postgresql.buildInputs;
+
+  meta = {
+    description = "Framework for building trusted language extensions for PostgreSQL";
+    homepage = "https://github.com/aws/pg_tle";
+    changelog = "https://github.com/aws/pg_tle/releases/tag/v${version}";
+    maintainers = [ lib.maintainers.benchand ];
+    platforms = postgresql.meta.platforms;
+    license = lib.licenses.asl20;
+  };
+}

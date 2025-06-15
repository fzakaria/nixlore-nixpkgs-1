From: "Luke Granger-Brown" <git@lukegb.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] postgresqlPackages.ip4r: init at 2.4.2
Date: Sun, 15 Jun 2025 22:30:07 +0000
Message-ID: <417076.patch.5a0374e20e33@nixpkgs.nixlore.dev>
In-Reply-To: <417076@nixpkgs.nixlore.dev>
References: <417076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417076/commits/5a0374e20e3377e95725c15eb304fe073ba72349
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/ext/ip4r.nix | 35 ++++++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/servers/sql/postgresql/ext/ip4r.nix

diff --git a/pkgs/servers/sql/postgresql/ext/ip4r.nix b/pkgs/servers/sql/postgresql/ext/ip4r.nix
new file mode 100644
index 000000000000..277ec10618a6
--- /dev/null
+++ b/pkgs/servers/sql/postgresql/ext/ip4r.nix
@@ -0,0 +1,35 @@
+{
+  fetchFromGitHub,
+  gitUpdater,
+  lib,
+  postgresql,
+  postgresqlBuildExtension,
+  postgresqlTestExtension,
+}:
+
+postgresqlBuildExtension (finalAttrs: {
+  pname = "ip4r";
+  version = "2.4.2";
+
+  src = fetchFromGitHub {
+    owner = "RhodiumToad";
+    repo = "ip4r";
+    tag = "${finalAttrs.version}";
+    hash = "sha256-3chAD4f4A6VlXVSI0kfC/ANcnFy4vBp4FZpT6QRAueQ=";
+  };
+
+  passthru.tests = {
+    extension = postgresqlTestExtension {
+      inherit (finalAttrs) finalPackage;
+      sql = "CREATE EXTENSION ip4r;";
+    };
+  };
+
+  meta = {
+    description = "IPv4/v6 and IPv4/v6 range index type for PostgreSQL";
+    homepage = "https://github.com/RhodiumToad/ip4r";
+    license = lib.licenses.postgresql;
+    maintainers = with lib.maintainers; [ lukegb ];
+    inherit (postgresql.meta) platforms;
+  };
+})

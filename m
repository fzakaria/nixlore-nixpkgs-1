From: "tebro" <git@tebro.simplelogin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sql-migrate: init at 1.8.0
Date: Mon, 12 May 2025 20:17:28 +0000
Message-ID: <406562.patch.5464d0d811c3@nixpkgs.nixlore.dev>
In-Reply-To: <406562@nixpkgs.nixlore.dev>
References: <406562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406562/commits/5464d0d811c3a23478fc6f00a2c837c42cd89825
X-GitHub-Login: Tebro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sq/sql-migrate/package.nix | 26 +++++++++++++++++++++++++
 1 file changed, 26 insertions(+)
 create mode 100644 pkgs/by-name/sq/sql-migrate/package.nix

diff --git a/pkgs/by-name/sq/sql-migrate/package.nix b/pkgs/by-name/sq/sql-migrate/package.nix
new file mode 100644
index 000000000000..3d84128bf142
--- /dev/null
+++ b/pkgs/by-name/sq/sql-migrate/package.nix
@@ -0,0 +1,26 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+buildGoModule rec {
+  pname = "sql-migrate";
+  version = "1.8.0";
+
+  src = fetchFromGitHub {
+    owner = "rubenv";
+    repo = "sql-migrate";
+    tag = "v${version}";
+    hash = "sha256-zk1ryQSjmO1ziZvMeb3BOb5rvZWgbZm39Sz1N9dJ8dM=";
+  };
+
+  vendorHash = "sha256-p/7oKqvbCNWom9q6UaY89GZ4sv0hx1IuzCIw0CH1EwQ=";
+
+  meta = {
+    description = "SQL Schema migration tool for Go. Based on gorp and goose";
+    homepage = "https://github.com/rubenv/sql-migrate";
+    mainProgram = "sql-migrate";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.tebro ];
+  };
+}

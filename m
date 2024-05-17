From: "Renzo Carbonara" <gnuk0001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pgx_ulid: init at 0.1.4
Date: Fri, 17 May 2024 08:28:39 +0000
Message-ID: <312398.patch.07553570ed00@nixpkgs.nixlore.dev>
In-Reply-To: <312398@nixpkgs.nixlore.dev>
References: <312398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312398/commits/07553570ed00fc13914b860a4e18a2733ca7dd34
X-GitHub-Login: k0001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/ext/default.nix  |  2 ++
 pkgs/servers/sql/postgresql/ext/pgx_ulid.nix | 31 ++++++++++++++++++++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/servers/sql/postgresql/ext/pgx_ulid.nix

diff --git a/pkgs/servers/sql/postgresql/ext/default.nix b/pkgs/servers/sql/postgresql/ext/default.nix
index 6166bda6b41d..e7b3fb48fa51 100644
--- a/pkgs/servers/sql/postgresql/ext/default.nix
+++ b/pkgs/servers/sql/postgresql/ext/default.nix
@@ -99,6 +99,8 @@ self: super: {
 
     pg_uuidv7 = super.callPackage ./pg_uuidv7.nix { };
 
+    pgx_ulid = super.callPackage ./pgx_ulid.nix { };
+
     repmgr = super.callPackage ./repmgr.nix { };
 
     rum = super.callPackage ./rum.nix { };
diff --git a/pkgs/servers/sql/postgresql/ext/pgx_ulid.nix b/pkgs/servers/sql/postgresql/ext/pgx_ulid.nix
new file mode 100644
index 000000000000..8a8f05bca4df
--- /dev/null
+++ b/pkgs/servers/sql/postgresql/ext/pgx_ulid.nix
@@ -0,0 +1,31 @@
+{ lib, fetchFromGitHub, buildPgrxExtension, postgresql, gitUpdater }:
+
+buildPgrxExtension rec {
+  inherit postgresql;
+
+  pname = "pgx_ulid";
+  version = "0.1.4";
+
+  src = fetchFromGitHub {
+    owner = "pksunkara";
+    repo = "pgx_ulid";
+    # rev: This is one commit past v0.1.4. It adds the Cargo.lock file.
+    rev = "566bc1b21fa88276d7d7c27dd3cd4b74458dbc10";
+    hash = "sha256-o6BnoaXIg4zbg86fTTcgydrl1JeykZxwDcvWz8+h31g=";
+  };
+  cargoHash = "sha256-nUI+QXhNgcmqRU/dY3Sk8bwdndJE8TT00LEFoauZ97s=";
+
+  passthru.updateScript = gitUpdater { rev-prefix = "v"; };
+
+  # Tests try to write to the nix store.
+  doCheck = false;
+
+  meta = with lib; {
+    description = "A PostgreSQL extension to support ULID";
+    homepage = "https://github.com/pksunkara/pgx_ulid";
+    maintainers = [ maintainers.renzo ];
+    platforms = postgresql.meta.platforms;
+    license = licenses.mit;
+    broken = versionOlder postgresql.version "11";
+  };
+}

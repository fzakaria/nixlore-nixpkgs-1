From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] yaziPlugins.duckdb: init at 25.4.8-unstable-2025-04-08
Date: Sat, 12 Apr 2025 00:17:40 +0000
Message-ID: <398038.patch.c315b3bf576f@nixpkgs.nixlore.dev>
In-Reply-To: <398038@nixpkgs.nixlore.dev>
References: <398038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398038/commits/c315b3bf576f1e623e90742180582424d947c4e4
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ya/yazi/plugins/duckdb/default.nix        | 23 +++++++++++++++++++
 1 file changed, 23 insertions(+)
 create mode 100644 pkgs/by-name/ya/yazi/plugins/duckdb/default.nix

diff --git a/pkgs/by-name/ya/yazi/plugins/duckdb/default.nix b/pkgs/by-name/ya/yazi/plugins/duckdb/default.nix
new file mode 100644
index 000000000000..80432ea97b14
--- /dev/null
+++ b/pkgs/by-name/ya/yazi/plugins/duckdb/default.nix
@@ -0,0 +1,23 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkYaziPlugin,
+}:
+mkYaziPlugin {
+  pname = "duckdb.yazi";
+  version = "25.4.8-unstable-2025-04-08";
+
+  src = fetchFromGitHub {
+    owner = "wylie102";
+    repo = "duckdb.yazi";
+    rev = "eaa748c62e24f593104569d2dc15d50b1d48497b";
+    hash = "sha256-snQ+n7n+71mqAsdzrXcI2v7Bg0trrbiHv3mIAxldqlc=";
+  };
+
+  meta = {
+    description = "Yazi plugin that uses duckdb to preview data files.";
+    homepage = "https://github.com/wylie102/duckdb.yazi";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ khaneliman ];
+  };
+}

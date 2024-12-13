From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] zenoh-backend-rocksdb: init at 1.1.0
Date: Fri, 13 Dec 2024 09:59:49 +0000
Message-ID: <364855.patch.8a79f48ea641@nixpkgs.nixlore.dev>
In-Reply-To: <364855@nixpkgs.nixlore.dev>
References: <364855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364855/commits/8a79f48ea6410b2bdb80cd3b95ade6c62518e3c9
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ze/zenoh-backend-rocksdb/package.nix      | 50 +++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 pkgs/by-name/ze/zenoh-backend-rocksdb/package.nix

diff --git a/pkgs/by-name/ze/zenoh-backend-rocksdb/package.nix b/pkgs/by-name/ze/zenoh-backend-rocksdb/package.nix
new file mode 100644
index 000000000000..f47ab1cd931b
--- /dev/null
+++ b/pkgs/by-name/ze/zenoh-backend-rocksdb/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  bzip2,
+  zstd,
+  rocksdb_8_11,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "zenoh-backend-rocksdb";
+  version = "1.1.0";
+
+  src = fetchFromGitHub {
+    owner = "eclipse-zenoh";
+    repo = "zenoh-backend-rocksdb";
+    tag = version;
+    hash = "sha256-QCUS3jiWa2gbD/X/Va8s5WX4+3RKFOizh8FB/nsqWGM=";
+  };
+
+  cargoHash = "sha256-k7u4P3ropwgzaqN/bom4mfOsXvNHmn3VQc7NUakgusA=";
+
+  nativeBuildInputs = [
+    pkg-config
+    rustPlatform.bindgenHook
+  ];
+
+  buildInputs = [
+    bzip2
+    zstd
+  ];
+
+  env = {
+    ROCKSDB_INCLUDE_DIR = "${rocksdb_8_11}/include";
+    ROCKSDB_LIB_DIR = "${rocksdb_8_11}/lib";
+    ZSTD_SYS_USE_PKG_CONFIG = true;
+  };
+
+  meta = {
+    description = "Backend and Storages for zenoh using RocksDB";
+    homepage = "https://github.com/eclipse-zenoh/zenoh-backend-rocksdb";
+    license = with lib.licenses; [
+      epl20
+      asl20
+    ];
+    maintainers = with lib.maintainers; [ markuskowa ];
+    platforms = lib.platforms.linux;
+  };
+}

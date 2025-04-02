From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] apache-orc: init at 2.1.1
Date: Wed, 02 Apr 2025 17:42:21 +0000
Message-ID: <395541.patch.48ff1824abfa@nixpkgs.nixlore.dev>
In-Reply-To: <395541@nixpkgs.nixlore.dev>
References: <395541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395541/commits/48ff1824abfabd61bd9ff30eff49a943122ada3e
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apache-orc/package.nix | 81 ++++++++++++++++++++++++++
 1 file changed, 81 insertions(+)
 create mode 100644 pkgs/by-name/ap/apache-orc/package.nix

diff --git a/pkgs/by-name/ap/apache-orc/package.nix b/pkgs/by-name/ap/apache-orc/package.nix
new file mode 100644
index 000000000000..b64b6683c2b1
--- /dev/null
+++ b/pkgs/by-name/ap/apache-orc/package.nix
@@ -0,0 +1,81 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchurl,
+  fetchpatch,
+  cmake,
+  gtest,
+  lz4,
+  protobuf,
+  snappy,
+  zlib,
+  zstd,
+}:
+
+let
+  orc-format = fetchurl {
+    name = "orc-format-1.0.0.tar.gz";
+    url = "https://www.apache.org/dyn/closer.lua/orc/orc-format-1.0.0/orc-format-1.0.0.tar.gz?action=download";
+    hash = "sha256-c5+uX/lLH4ErQTB3KANhBFv5LlEO8Es0phDiOpRdjNU=";
+  };
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "apache-orc";
+  version = "2.1.1";
+
+  src = fetchFromGitHub {
+    owner = "apache";
+    repo = "orc";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Ib02mIUQaLEVwIBv5xdKDyX+FeI8vhh9+5hM7miKwHo=";
+  };
+
+  patches = [
+    # Patch that adds 2 missing imports in source files
+    # To be removed this PR land: https://github.com/apache/orc/pull/2175
+    (fetchpatch {
+      url = "https://github.com/apache/orc/commit/fb20db2440226da6b92d38ce260e5b850d2f0092.patch";
+      hash = "sha256-rHGECXJoBPgZ62yZciYdSMq4pGnVt75lxkHyO46IiyQ=";
+    })
+  ];
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  buildInputs = [
+    gtest
+    lz4
+    protobuf
+    snappy
+    zlib
+    zstd
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeFeature "CMAKE_BUILD_TYPE" "Release")
+    (lib.cmakeBool "BUILD_JAVA" false)
+    (lib.cmakeBool "STOP_BUILD_ON_WARNING" true)
+    (lib.cmakeBool "INSTALL_VENDORED_LIBS" false)
+  ];
+
+  env = {
+    GTEST_HOME = gtest.dev;
+    LZ4_ROOT = lz4;
+    ORC_FORMAT_URL = orc-format;
+    PROTOBUF_HOME = protobuf;
+    SNAPPY_ROOT = snappy.dev;
+    ZLIB_ROOT = zlib.dev;
+    ZSTD_ROOT = zstd.dev;
+  };
+
+  meta = {
+    changelog = "https://github.com/apache/orc/releases/tag/v${finalAttrs.version}";
+    description = "The smallest, fastest columnar storage for Hadoop workloads";
+    homepage = "https://github.com/apache/orc/";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ drupol ];
+    platforms = lib.platforms.all;
+  };
+})

From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] mongoc: move to pkgs/by-name
Date: Mon, 13 Jan 2025 21:27:47 +0000
Message-ID: <373559.patch.7b65020db058@nixpkgs.nixlore.dev>
In-Reply-To: <373559@nixpkgs.nixlore.dev>
References: <373559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373559/commits/7b65020db05823dae6ff3aac686f98fc738df557
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mongoc/package.nix            | 60 +++++++++++++++++
 pkgs/development/libraries/mongoc/default.nix | 65 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 60 insertions(+), 67 deletions(-)
 create mode 100644 pkgs/by-name/mo/mongoc/package.nix
 delete mode 100644 pkgs/development/libraries/mongoc/default.nix

diff --git a/pkgs/by-name/mo/mongoc/package.nix b/pkgs/by-name/mo/mongoc/package.nix
new file mode 100644
index 000000000000..6f23158bd851
--- /dev/null
+++ b/pkgs/by-name/mo/mongoc/package.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  openssl,
+  zlib,
+  zstd,
+  icu,
+  cyrus_sasl,
+  snappy,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "mongoc";
+  version = "1.29.2";
+
+  src = fetchFromGitHub {
+    owner = "mongodb";
+    repo = "mongo-c-driver";
+    tag = version;
+    hash = "sha256-nhAbe85onBgWDu20yxR9xapOpca28ayP7peXf4H6i+Y=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  buildInputs = [
+    openssl
+    zlib
+    zstd
+    icu
+    cyrus_sasl
+    snappy
+  ];
+
+  cmakeFlags = [
+    "-DBUILD_VERSION=${version}"
+    "-DENABLE_UNINSTALL=OFF"
+    "-DENABLE_AUTOMATIC_INIT_AND_CLEANUP=OFF"
+    "-DCMAKE_INSTALL_LIBDIR=lib"
+  ];
+
+  # remove forbidden reference to $TMPDIR
+  preFixup = ''
+    rm -rf src/{libmongoc,libbson}
+  '';
+
+  meta = with lib; {
+    description = "Official C client library for MongoDB";
+    homepage = "http://mongoc.org";
+    license = licenses.asl20;
+    mainProgram = "mongoc-stat";
+    maintainers = with maintainers; [ archer-65 ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/development/libraries/mongoc/default.nix b/pkgs/development/libraries/mongoc/default.nix
deleted file mode 100644
index 449173248ef3..000000000000
--- a/pkgs/development/libraries/mongoc/default.nix
+++ /dev/null
@@ -1,65 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  pkg-config,
-  openssl,
-  zlib,
-  zstd,
-  icu,
-  cyrus_sasl,
-  snappy,
-  darwin,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "mongoc";
-  version = "1.29.2";
-
-  src = fetchFromGitHub {
-    owner = "mongodb";
-    repo = "mongo-c-driver";
-    tag = version;
-    hash = "sha256-nhAbe85onBgWDu20yxR9xapOpca28ayP7peXf4H6i+Y=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-  ];
-
-  buildInputs =
-    [
-      openssl
-      zlib
-      zstd
-      icu
-      cyrus_sasl
-      snappy
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      darwin.apple_sdk_11_0.frameworks.Security
-    ];
-
-  cmakeFlags = [
-    "-DBUILD_VERSION=${version}"
-    "-DENABLE_UNINSTALL=OFF"
-    "-DENABLE_AUTOMATIC_INIT_AND_CLEANUP=OFF"
-    "-DCMAKE_INSTALL_LIBDIR=lib"
-  ];
-
-  # remove forbidden reference to $TMPDIR
-  preFixup = ''
-    rm -rf src/{libmongoc,libbson}
-  '';
-
-  meta = with lib; {
-    description = "Official C client library for MongoDB";
-    homepage = "http://mongoc.org";
-    license = licenses.asl20;
-    mainProgram = "mongoc-stat";
-    maintainers = with maintainers; [ archer-65 ];
-    platforms = platforms.all;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1e421a82afd7..d6b507234f73 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17671,8 +17671,6 @@ with pkgs;
     icu = icu71;
   };
 
-  mongoc = darwin.apple_sdk_11_0.callPackage ../development/libraries/mongoc { };
-
   mongocxx = callPackage ../development/libraries/mongocxx/default.nix { };
 
   muse = libsForQt5.callPackage ../applications/audio/muse { };

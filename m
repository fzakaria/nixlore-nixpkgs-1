From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] libmongocrypt: move to pkgs/by-name
Date: Mon, 13 Jan 2025 21:27:48 +0000
Message-ID: <373559.patch.0a3b5ed61385@nixpkgs.nixlore.dev>
In-Reply-To: <373559@nixpkgs.nixlore.dev>
References: <373559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373559/commits/0a3b5ed61385832b48ed0c241728ba1d4666df22
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libmongocrypt/package.nix     | 61 +++++++++++++++++
 .../libraries/libmongocrypt/default.nix       | 65 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 61 insertions(+), 67 deletions(-)
 create mode 100644 pkgs/by-name/li/libmongocrypt/package.nix
 delete mode 100644 pkgs/development/libraries/libmongocrypt/default.nix

diff --git a/pkgs/by-name/li/libmongocrypt/package.nix b/pkgs/by-name/li/libmongocrypt/package.nix
new file mode 100644
index 000000000000..128534dd0543
--- /dev/null
+++ b/pkgs/by-name/li/libmongocrypt/package.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchpatch,
+  cmake,
+  pkg-config,
+  mongoc,
+  openssl,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "libmongocrypt";
+  version = "1.7.4";
+
+  src = fetchFromGitHub {
+    owner = "mongodb";
+    repo = pname;
+    rev = version;
+    hash = "sha256-I4KG2BHAovin9EaF8lNzJzucARvi0Qptz5Y9gTt3WkE=";
+  };
+
+  patches = [
+    # fix pkg-config files
+    # submitted upstream: https://github.com/mongodb/libmongocrypt/pull/634
+    (fetchpatch {
+      url = "https://github.com/mongodb/libmongocrypt/commit/5514cf0a366c4d0dc1b0f2a62201f0f1161054da.diff";
+      hash = "sha256-eMSn6MRnc3yKfU2u/Bg3juWiupDzY1DUGi1/HSRftIs=";
+    })
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  buildInputs = [
+    mongoc
+    openssl
+  ];
+
+  cmakeFlags = [
+    # all three of these are required to use system libbson
+    "-DUSE_SHARED_LIBBSON=ON"
+    "-DMONGOCRYPT_MONGOC_DIR=USE-SYSTEM"
+    "-DENABLE_ONLINE_TESTS=OFF"
+
+    # this pulls in a library we don't have
+    "-DMONGOCRYPT_ENABLE_DECIMAL128=OFF"
+
+    # this avoids a dependency on Python
+    "-DBUILD_VERSION=${version}"
+  ];
+
+  meta = with lib; {
+    description = "Required C library for client-side and queryable encryption in MongoDB";
+    homepage = "https://github.com/mongodb/libmongocrypt";
+    license = licenses.asl20;
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/development/libraries/libmongocrypt/default.nix b/pkgs/development/libraries/libmongocrypt/default.nix
deleted file mode 100644
index 5792903067d5..000000000000
--- a/pkgs/development/libraries/libmongocrypt/default.nix
+++ /dev/null
@@ -1,65 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  fetchpatch,
-  cmake,
-  pkg-config,
-  mongoc,
-  openssl,
-  darwin,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "libmongocrypt";
-  version = "1.7.4";
-
-  src = fetchFromGitHub {
-    owner = "mongodb";
-    repo = pname;
-    rev = version;
-    hash = "sha256-I4KG2BHAovin9EaF8lNzJzucARvi0Qptz5Y9gTt3WkE=";
-  };
-
-  patches = [
-    # fix pkg-config files
-    # submitted upstream: https://github.com/mongodb/libmongocrypt/pull/634
-    (fetchpatch {
-      url = "https://github.com/mongodb/libmongocrypt/commit/5514cf0a366c4d0dc1b0f2a62201f0f1161054da.diff";
-      hash = "sha256-eMSn6MRnc3yKfU2u/Bg3juWiupDzY1DUGi1/HSRftIs=";
-    })
-  ];
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-  ];
-  buildInputs =
-    [
-      mongoc
-      openssl
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      darwin.apple_sdk_11_0.frameworks.Security
-    ];
-
-  cmakeFlags = [
-    # all three of these are required to use system libbson
-    "-DUSE_SHARED_LIBBSON=ON"
-    "-DMONGOCRYPT_MONGOC_DIR=USE-SYSTEM"
-    "-DENABLE_ONLINE_TESTS=OFF"
-
-    # this pulls in a library we don't have
-    "-DMONGOCRYPT_ENABLE_DECIMAL128=OFF"
-
-    # this avoids a dependency on Python
-    "-DBUILD_VERSION=${version}"
-  ];
-
-  meta = with lib; {
-    description = "Required C library for client-side and queryable encryption in MongoDB";
-    homepage = "https://github.com/mongodb/libmongocrypt";
-    license = licenses.asl20;
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d6b507234f73..6689436fff09 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4156,8 +4156,6 @@ with pkgs;
 
   libirc = libsForQt5.callPackage ../development/libraries/libirc { };
 
-  libmongocrypt = darwin.apple_sdk_11_0.callPackage ../development/libraries/libmongocrypt { };
-
   libportal-gtk3 = libportal.override { variant = "gtk3"; };
   libportal-gtk4 = libportal.override { variant = "gtk4"; };
   libportal-qt5 = libportal.override { variant = "qt5"; };

From: "Luflosi" <luflosi@luflosi.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] darling-dmg: migrate to by-name
Date: Mon, 01 Jul 2024 20:02:32 +0000
Message-ID: <323877.patch.496099641c37@nixpkgs.nixlore.dev>
In-Reply-To: <323877@nixpkgs.nixlore.dev>
References: <323877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323877/commits/496099641c37292cc00e438336fec1cb5f0ceeb7
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/darling-dmg/package.nix       | 37 +++++++++++++++++++
 .../tools/filesystems/darling-dmg/default.nix | 37 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 37 insertions(+), 39 deletions(-)
 create mode 100644 pkgs/by-name/da/darling-dmg/package.nix
 delete mode 100644 pkgs/tools/filesystems/darling-dmg/default.nix

diff --git a/pkgs/by-name/da/darling-dmg/package.nix b/pkgs/by-name/da/darling-dmg/package.nix
new file mode 100644
index 000000000000..4fca75a45bc8
--- /dev/null
+++ b/pkgs/by-name/da/darling-dmg/package.nix
@@ -0,0 +1,37 @@
+{ lib, stdenv, fetchFromGitHub, cmake, fuse, zlib, bzip2, openssl, libxml2, icu, lzfse, libiconv
+, nixosTests
+}:
+
+stdenv.mkDerivation {
+  pname = "darling-dmg";
+  version = "1.0.4-unstable-2023-07-26";
+
+  src = fetchFromGitHub {
+    owner = "darlinghq";
+    repo = "darling-dmg";
+    rev = "a36bf0c07b16675b446377890c5f6f74563f84dd";
+    hash = "sha256-QM75GuFHl2gRlRw1BmTexUE1d9YNnhG0qmTqmE9kMX4=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+  buildInputs = [ fuse openssl zlib bzip2 libxml2 icu lzfse ]
+    ++ lib.optionals stdenv.isDarwin [ libiconv ];
+
+  CXXFLAGS = [
+    "-DCOMPILE_WITH_LZFSE=1"
+    "-llzfse"
+  ];
+
+  passthru.tests = {
+    inherit (nixosTests) darling-dmg;
+  };
+
+  meta = with lib; {
+    homepage = "https://www.darlinghq.org/";
+    description = "FUSE module for .dmg files (containing an HFS+ filesystem)";
+    mainProgram = "darling-dmg";
+    platforms = platforms.unix;
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ Luflosi ];
+  };
+}
diff --git a/pkgs/tools/filesystems/darling-dmg/default.nix b/pkgs/tools/filesystems/darling-dmg/default.nix
deleted file mode 100644
index 4fca75a45bc8..000000000000
--- a/pkgs/tools/filesystems/darling-dmg/default.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, cmake, fuse, zlib, bzip2, openssl, libxml2, icu, lzfse, libiconv
-, nixosTests
-}:
-
-stdenv.mkDerivation {
-  pname = "darling-dmg";
-  version = "1.0.4-unstable-2023-07-26";
-
-  src = fetchFromGitHub {
-    owner = "darlinghq";
-    repo = "darling-dmg";
-    rev = "a36bf0c07b16675b446377890c5f6f74563f84dd";
-    hash = "sha256-QM75GuFHl2gRlRw1BmTexUE1d9YNnhG0qmTqmE9kMX4=";
-  };
-
-  nativeBuildInputs = [ cmake ];
-  buildInputs = [ fuse openssl zlib bzip2 libxml2 icu lzfse ]
-    ++ lib.optionals stdenv.isDarwin [ libiconv ];
-
-  CXXFLAGS = [
-    "-DCOMPILE_WITH_LZFSE=1"
-    "-llzfse"
-  ];
-
-  passthru.tests = {
-    inherit (nixosTests) darling-dmg;
-  };
-
-  meta = with lib; {
-    homepage = "https://www.darlinghq.org/";
-    description = "FUSE module for .dmg files (containing an HFS+ filesystem)";
-    mainProgram = "darling-dmg";
-    platforms = platforms.unix;
-    license = licenses.gpl3Only;
-    maintainers = with maintainers; [ Luflosi ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8112217897fe..f68fd8d4c357 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -38951,8 +38951,6 @@ with pkgs;
 
   cnijfilter2 = callPackage ../misc/cups/drivers/cnijfilter2 { };
 
-  darling-dmg = callPackage ../tools/filesystems/darling-dmg { };
-
   depotdownloader = callPackage ../tools/misc/depotdownloader { };
 
   dbacl = callPackage ../tools/misc/dbacl { };

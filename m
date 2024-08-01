From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] zchunk: migrate to by-name
Date: Thu, 01 Aug 2024 02:59:18 +0000
Message-ID: <331432.patch.117d6362c25e@nixpkgs.nixlore.dev>
In-Reply-To: <331432@nixpkgs.nixlore.dev>
References: <331432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331432/commits/117d6362c25e3a6f9fcd5ac45207f66dde51ad5c
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zc/zchunk/package.nix            | 51 +++++++++++++++++++
 pkgs/development/libraries/zchunk/default.nix | 51 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 51 insertions(+), 53 deletions(-)
 create mode 100644 pkgs/by-name/zc/zchunk/package.nix
 delete mode 100644 pkgs/development/libraries/zchunk/default.nix

diff --git a/pkgs/by-name/zc/zchunk/package.nix b/pkgs/by-name/zc/zchunk/package.nix
new file mode 100644
index 000000000000..dd35961d085f
--- /dev/null
+++ b/pkgs/by-name/zc/zchunk/package.nix
@@ -0,0 +1,51 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, argp-standalone
+, curl
+, meson
+, ninja
+, pkg-config
+, zstd
+}:
+
+stdenv.mkDerivation rec {
+  pname = "zchunk";
+  version = "1.4.0";
+
+  src = fetchFromGitHub {
+    owner = "zchunk";
+    repo = pname;
+    rev = version;
+    hash = "sha256-GiZM8Jh+v0US8xr90rySY0Ud3eAAl8UqLi162zDR3qw=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+  ];
+
+  buildInputs = [
+    curl
+    zstd
+  ] ++ lib.optional stdenv.isDarwin argp-standalone;
+
+  outputs = [ "out" "lib" "dev" ];
+
+  meta = with lib; {
+    homepage = "https://github.com/zchunk/zchunk";
+    description = "File format designed for highly efficient deltas while maintaining good compression";
+    longDescription = ''
+      zchunk is a compressed file format that splits the file into independent
+      chunks. This allows you to only download changed chunks when downloading a
+      new version of the file, and also makes zchunk files efficient over rsync.
+
+      zchunk files are protected with strong checksums to verify that the file
+      you downloaded is, in fact, the file you wanted.
+    '';
+    license = licenses.bsd2;
+    maintainers = with maintainers; [ AndersonTorres ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/development/libraries/zchunk/default.nix b/pkgs/development/libraries/zchunk/default.nix
deleted file mode 100644
index dd35961d085f..000000000000
--- a/pkgs/development/libraries/zchunk/default.nix
+++ /dev/null
@@ -1,51 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, argp-standalone
-, curl
-, meson
-, ninja
-, pkg-config
-, zstd
-}:
-
-stdenv.mkDerivation rec {
-  pname = "zchunk";
-  version = "1.4.0";
-
-  src = fetchFromGitHub {
-    owner = "zchunk";
-    repo = pname;
-    rev = version;
-    hash = "sha256-GiZM8Jh+v0US8xr90rySY0Ud3eAAl8UqLi162zDR3qw=";
-  };
-
-  nativeBuildInputs = [
-    meson
-    ninja
-    pkg-config
-  ];
-
-  buildInputs = [
-    curl
-    zstd
-  ] ++ lib.optional stdenv.isDarwin argp-standalone;
-
-  outputs = [ "out" "lib" "dev" ];
-
-  meta = with lib; {
-    homepage = "https://github.com/zchunk/zchunk";
-    description = "File format designed for highly efficient deltas while maintaining good compression";
-    longDescription = ''
-      zchunk is a compressed file format that splits the file into independent
-      chunks. This allows you to only download changed chunks when downloading a
-      new version of the file, and also makes zchunk files efficient over rsync.
-
-      zchunk files are protected with strong checksums to verify that the file
-      you downloaded is, in fact, the file you wanted.
-    '';
-    license = licenses.bsd2;
-    maintainers = with maintainers; [ AndersonTorres ];
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 797047833e74..5eac38a472ce 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24622,8 +24622,6 @@ with pkgs;
 
   yyjson = callPackage ../development/libraries/yyjson { };
 
-  zchunk = callPackage ../development/libraries/zchunk { };
-
   zeitgeist = callPackage ../development/libraries/zeitgeist { };
 
   zlib = callPackage ../development/libraries/zlib { };

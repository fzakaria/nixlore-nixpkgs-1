From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libcyaml: migrate to by-name
Date: Sun, 01 Sep 2024 01:20:07 +0000
Message-ID: <338707.patch.56b92e141a61@nixpkgs.nixlore.dev>
In-Reply-To: <338707@nixpkgs.nixlore.dev>
References: <338707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338707/commits/56b92e141a610b8b40595a673396a38d93ccfa4c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libcyaml/package.nix          | 27 +++++++++++++++++++
 .../libraries/libcyaml/default.nix            | 27 -------------------
 pkgs/top-level/all-packages.nix               |  2 --
 3 files changed, 27 insertions(+), 29 deletions(-)
 create mode 100644 pkgs/by-name/li/libcyaml/package.nix
 delete mode 100644 pkgs/development/libraries/libcyaml/default.nix

diff --git a/pkgs/by-name/li/libcyaml/package.nix b/pkgs/by-name/li/libcyaml/package.nix
new file mode 100644
index 000000000000..9a7ce9ea1541
--- /dev/null
+++ b/pkgs/by-name/li/libcyaml/package.nix
@@ -0,0 +1,27 @@
+{ stdenv, lib, fetchFromGitHub
+, libyaml
+}:
+
+stdenv.mkDerivation rec {
+  pname = "libcyaml";
+  version = "1.4.2";
+
+  src = fetchFromGitHub {
+    owner = "tlsa";
+    repo = "libcyaml";
+    rev = "v${version}";
+    sha256 = "sha256-JIN/cvh9PRl4/K0Z3WZtSCA3casBxyaxNxjXZZdQRWQ=";
+  };
+
+  buildInputs = [ libyaml ];
+
+  makeFlags = [ "VARIANT=release" "PREFIX=$(out)" ];
+
+  meta = with lib; {
+    homepage = "https://github.com/tlsa/libcyaml";
+    description = "C library for reading and writing YAML";
+    changelog = "https://github.com/tlsa/libcyaml/raw/v${version}/CHANGES.md";
+    license = licenses.isc;
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/development/libraries/libcyaml/default.nix b/pkgs/development/libraries/libcyaml/default.nix
deleted file mode 100644
index 9a7ce9ea1541..000000000000
--- a/pkgs/development/libraries/libcyaml/default.nix
+++ /dev/null
@@ -1,27 +0,0 @@
-{ stdenv, lib, fetchFromGitHub
-, libyaml
-}:
-
-stdenv.mkDerivation rec {
-  pname = "libcyaml";
-  version = "1.4.2";
-
-  src = fetchFromGitHub {
-    owner = "tlsa";
-    repo = "libcyaml";
-    rev = "v${version}";
-    sha256 = "sha256-JIN/cvh9PRl4/K0Z3WZtSCA3casBxyaxNxjXZZdQRWQ=";
-  };
-
-  buildInputs = [ libyaml ];
-
-  makeFlags = [ "VARIANT=release" "PREFIX=$(out)" ];
-
-  meta = with lib; {
-    homepage = "https://github.com/tlsa/libcyaml";
-    description = "C library for reading and writing YAML";
-    changelog = "https://github.com/tlsa/libcyaml/raw/v${version}/CHANGES.md";
-    license = licenses.isc;
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b005d902b096..9637be2698b5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22410,8 +22410,6 @@ with pkgs;
 
   yas = callPackage ../development/libraries/yas { };
 
-  libcyaml = callPackage ../development/libraries/libcyaml { };
-
   rang = callPackage ../development/libraries/rang { };
 
   libykclient = callPackage ../development/libraries/libykclient { };

From: "Simon Hauser" <simon.hauser@helsinki-systems.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mariadb-galera: 26.4.19 -> 26.4.20
Date: Mon, 05 Aug 2024 09:51:47 +0000
Message-ID: <332445.patch.564236b38468@nixpkgs.nixlore.dev>
In-Reply-To: <332445@nixpkgs.nixlore.dev>
References: <332445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332445/commits/564236b384688774f71312f77229e11d98dc9a22
X-GitHub-Login: Conni2461
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mariadb-galera/package.nix  | 58 +++++++++++++++++++++
 pkgs/servers/sql/mariadb/galera/default.nix | 46 ----------------
 pkgs/top-level/all-packages.nix             |  2 -
 3 files changed, 58 insertions(+), 48 deletions(-)
 create mode 100644 pkgs/by-name/ma/mariadb-galera/package.nix
 delete mode 100644 pkgs/servers/sql/mariadb/galera/default.nix

diff --git a/pkgs/by-name/ma/mariadb-galera/package.nix b/pkgs/by-name/ma/mariadb-galera/package.nix
new file mode 100644
index 000000000000..0d85c9f3d56b
--- /dev/null
+++ b/pkgs/by-name/ma/mariadb-galera/package.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  asio,
+  boost,
+  check,
+  openssl,
+  cmake,
+  nixosTests,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "mariadb-galera";
+  version = "26.4.20";
+
+  src = fetchFromGitHub {
+    owner = "codership";
+    repo = "galera";
+    rev = "release_${version}";
+    hash = "sha256-R2YQtAuqPkOtcvjS5PPcqAqu153N2+0/WjZt96ZSI1A=";
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  buildInputs = [
+    asio
+    boost.dev
+    check
+    openssl
+  ];
+
+  preConfigure = ''
+    # make sure bundled asio cannot be used, but leave behind license, because it gets installed
+    rm -r asio/{asio,asio.hpp}
+  '';
+
+  postInstall = ''
+    # for backwards compatibility
+    mkdir $out/lib/galera
+    ln -s $out/lib/libgalera_smm.so $out/lib/galera/libgalera_smm.so
+  '';
+
+  passthru.tests = {
+    inherit (nixosTests) mariadb-galera;
+  };
+
+  meta = with lib; {
+    description = "Galera 3 wsrep provider library";
+    mainProgram = "garbd";
+    homepage = "https://galeracluster.com/";
+    license = licenses.lgpl2Only;
+    maintainers = with maintainers; [ izorkin ] ++ teams.helsinki-systems.members;
+    platforms = platforms.all;
+    broken = stdenv.isDarwin;
+  };
+}
diff --git a/pkgs/servers/sql/mariadb/galera/default.nix b/pkgs/servers/sql/mariadb/galera/default.nix
deleted file mode 100644
index 2f0b4d0b2b5e..000000000000
--- a/pkgs/servers/sql/mariadb/galera/default.nix
+++ /dev/null
@@ -1,46 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, buildEnv
-, asio, boost, check, openssl, cmake
-, nixosTests
-}:
-
-stdenv.mkDerivation rec {
-  pname = "mariadb-galera";
-  version = "26.4.19";
-
-  src = fetchFromGitHub {
-    owner = "codership";
-    repo = "galera";
-    rev = "release_${version}";
-    hash = "sha256-DSYwOMBs7kxskTjEIO1AqXw+oAUeDXzX+qLNBuob0Jg=";
-    fetchSubmodules = true;
-  };
-
-  nativeBuildInputs = [ cmake ];
-
-  buildInputs = [ asio boost.dev check openssl ];
-
-  preConfigure = ''
-    # make sure bundled asio cannot be used, but leave behind license, because it gets installed
-    rm -r asio/{asio,asio.hpp}
-  '';
-
-  postInstall = ''
-    # for backwards compatibility
-    mkdir $out/lib/galera
-    ln -s $out/lib/libgalera_smm.so $out/lib/galera/libgalera_smm.so
-  '';
-
-  passthru.tests = {
-    inherit (nixosTests) mariadb-galera;
-  };
-
-  meta = with lib; {
-    description = "Galera 3 wsrep provider library";
-    mainProgram = "garbd";
-    homepage = "https://galeracluster.com/";
-    license = licenses.lgpl2Only;
-    maintainers = with maintainers; [ izorkin ] ++ teams.helsinki-systems.members;
-    platforms = platforms.all;
-    broken = stdenv.isDarwin;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6d08ebeca01e..0a8c15b7fafc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -25579,8 +25579,6 @@ with pkgs;
   mariadb-connector-c_3_2 = callPackage ../servers/sql/mariadb/connector-c/3_2.nix { };
   mariadb-connector-c_3_3 = callPackage ../servers/sql/mariadb/connector-c/3_3.nix { };
 
-  mariadb-galera = callPackage ../servers/sql/mariadb/galera { };
-
   inherit (import ../servers/sql/mariadb pkgs)
     mariadb_105
     mariadb_106

From: "Gepardgame" <thomas.degg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] moved to by-name folder
Date: Sun, 25 Feb 2024 14:57:58 +0000
Message-ID: <291370.patch.208e04d23969@nixpkgs.nixlore.dev>
In-Reply-To: <291370@nixpkgs.nixlore.dev>
References: <291370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291370/commits/208e04d2396949fdf984f2ccf7b383ef48f5a045
X-GitHub-Login: Gepardgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/liboprf/packages.nix          | 31 +++++++++++++++++++
 .../development/libraries/liboprf/default.nix | 31 -------------------
 pkgs/top-level/all-packages.nix               |  2 +-
 3 files changed, 32 insertions(+), 32 deletions(-)
 create mode 100644 pkgs/by-name/li/liboprf/packages.nix
 delete mode 100644 pkgs/development/libraries/liboprf/default.nix

diff --git a/pkgs/by-name/li/liboprf/packages.nix b/pkgs/by-name/li/liboprf/packages.nix
new file mode 100644
index 000000000000..607e413e2acf
--- /dev/null
+++ b/pkgs/by-name/li/liboprf/packages.nix
@@ -0,0 +1,31 @@
+{ lib, fetchFromGitHub, stdenv, makeWrapper, libsodium }:
+
+stdenv.mkDerivation rec {
+  pname = "liboprf";
+  version = "0.2.0";
+
+  src = fetchFromGitHub {
+    owner = "stef";
+    repo = "${pname}";
+    rev = "v${version}";
+    sha256 = "sha256-EHUz86JyKDdAJT+taqnjPfdqaGRNPHS7xqU6YA6jXS4=";
+  };
+
+  nativeBuildInputs = [ libsodium makeWrapper ];
+  dontConfigure = true;
+
+  buildPhase = ''
+    cd src
+    make'';
+
+  installPhase = ''
+    make install DESTDIR=$out
+  '';
+
+  meta = with lib; {
+    description = "liboprf - library providing OPRF and Threshold OPRF based on libsodium";
+    homepage = "https://github.com/stef/liboprf";
+    license = licenses.lgpl3;
+    maintainer = [ gepardgame ];
+  };
+}
diff --git a/pkgs/development/libraries/liboprf/default.nix b/pkgs/development/libraries/liboprf/default.nix
deleted file mode 100644
index 607e413e2acf..000000000000
--- a/pkgs/development/libraries/liboprf/default.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{ lib, fetchFromGitHub, stdenv, makeWrapper, libsodium }:
-
-stdenv.mkDerivation rec {
-  pname = "liboprf";
-  version = "0.2.0";
-
-  src = fetchFromGitHub {
-    owner = "stef";
-    repo = "${pname}";
-    rev = "v${version}";
-    sha256 = "sha256-EHUz86JyKDdAJT+taqnjPfdqaGRNPHS7xqU6YA6jXS4=";
-  };
-
-  nativeBuildInputs = [ libsodium makeWrapper ];
-  dontConfigure = true;
-
-  buildPhase = ''
-    cd src
-    make'';
-
-  installPhase = ''
-    make install DESTDIR=$out
-  '';
-
-  meta = with lib; {
-    description = "liboprf - library providing OPRF and Threshold OPRF based on libsodium";
-    homepage = "https://github.com/stef/liboprf";
-    license = licenses.lgpl3;
-    maintainer = [ gepardgame ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 136b281288f2..48c85954b41e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22651,7 +22651,7 @@ with pkgs;
 
   libnats-c = callPackage ../development/libraries/libnats-c { };
 
-  liboprf = callPackage ../development/libraries/liboprf { };
+  # liboprf = callPackage ../development/libraries/liboprf { };
 
   liburing = callPackage ../development/libraries/liburing { };
 

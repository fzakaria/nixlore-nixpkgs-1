From: "Gepardgame" <thomas.degg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] changed to package.nix
Date: Sun, 25 Feb 2024 14:57:59 +0000
Message-ID: <291370.patch.110e44c2a20f@nixpkgs.nixlore.dev>
In-Reply-To: <291370@nixpkgs.nixlore.dev>
References: <291370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291370/commits/110e44c2a20f2ad80a6f7d43719afa3736ecab54
X-GitHub-Login: Gepardgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/liboprf/package.nix  | 31 ++++++++++++++++++++++++++++
 pkgs/by-name/li/liboprf/packages.nix | 31 ----------------------------
 2 files changed, 31 insertions(+), 31 deletions(-)
 create mode 100644 pkgs/by-name/li/liboprf/package.nix
 delete mode 100644 pkgs/by-name/li/liboprf/packages.nix

diff --git a/pkgs/by-name/li/liboprf/package.nix b/pkgs/by-name/li/liboprf/package.nix
new file mode 100644
index 000000000000..607e413e2acf
--- /dev/null
+++ b/pkgs/by-name/li/liboprf/package.nix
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
diff --git a/pkgs/by-name/li/liboprf/packages.nix b/pkgs/by-name/li/liboprf/packages.nix
deleted file mode 100644
index 607e413e2acf..000000000000
--- a/pkgs/by-name/li/liboprf/packages.nix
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

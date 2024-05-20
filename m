From: "Emre YILMAZ" <z@emre.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nginx-rtmp: file name changed as package.nix, nixpkgs import removed
Date: Mon, 20 May 2024 23:44:12 +0000
Message-ID: <313261.patch.f06fd4264a7c@nixpkgs.nixlore.dev>
In-Reply-To: <313261@nixpkgs.nixlore.dev>
References: <313261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313261/commits/f06fd4264a7ca25dbebb3e88482ef35b928ceb20
X-GitHub-Login: delirehberi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Emre YILMAZ <z@emre.xyz>
---
 pkgs/by-name/ng/nginx-rtmp/default.nix | 44 ----------------------
 pkgs/by-name/ng/nginx-rtmp/package.nix | 51 ++++++++++++++++++++++++++
 2 files changed, 51 insertions(+), 44 deletions(-)
 delete mode 100644 pkgs/by-name/ng/nginx-rtmp/default.nix
 create mode 100644 pkgs/by-name/ng/nginx-rtmp/package.nix

diff --git a/pkgs/by-name/ng/nginx-rtmp/default.nix b/pkgs/by-name/ng/nginx-rtmp/default.nix
deleted file mode 100644
index a1b7c225dd05..000000000000
--- a/pkgs/by-name/ng/nginx-rtmp/default.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-{ pkgs ? import <nixpkgs> {} }:
-
-pkgs.stdenv.mkDerivation rec {
-  pname = "nginx-rtmp";
-  version = "1.21.4";  # Set the desired Nginx version
-
-  src = pkgs.fetchurl {
-    url = "http://nginx.org/download/nginx-${version}.tar.gz";
-    sha256 = "1ziv3xargxhxycd5hp6r3r5mww54nvvydiywcpsamg3i9r3jzxyi";
-  };
-
-  rtmpModule = pkgs.fetchFromGitHub {
-    owner = "arut";
-    repo = "nginx-rtmp-module";
-    rev = "refs/tags/v1.2.2";
-    sha256 = "sha256-0Gz8Hut7hxP3Tb9/ZTbqMHdts1Cshy3YhH4EMblehXg=";  # Verify and update the sha256
-  };
-
-  buildInputs = [ pkgs.openssl pkgs.pcre pkgs.zlib pkgs.libxcrypt ];
-
-  configureFlags = [
-    "--with-http_ssl_module "
-    "--add-module=${rtmpModule}"
-  ];
-  cf = pkgs.lib.concatStrings configureFlags;
-
-  buildPhase = ''
-    ./configure ${cf}
-    make
-  '';
-
-  installPhase = ''
-    make install DESTDIR=$out
-  '';
-
-  meta = with pkgs.lib; {
-    description = "NGINX with nginx-rtmp-module";
-    homepage = "https://github.com/arut/nginx-rtmp-module";
-    license = licenses.bsd2;
-    maintainers = with maintainers; [ delirehberi ];
-    platforms = platforms.unix;
-  };
-}
-
diff --git a/pkgs/by-name/ng/nginx-rtmp/package.nix b/pkgs/by-name/ng/nginx-rtmp/package.nix
new file mode 100644
index 000000000000..dcc735a9e5b8
--- /dev/null
+++ b/pkgs/by-name/ng/nginx-rtmp/package.nix
@@ -0,0 +1,51 @@
+{ lib,
+fetchFromGitHub ,
+fetchurl,
+openssl,
+pcre,
+zlib,
+libxcrypt
+}:
+
+pkgs.stdenv.mkDerivation rec {
+  pname = "nginx-rtmp";
+  version = "1.21.4";  # Set the desired Nginx version
+
+  src = fetchurl {
+    url = "http://nginx.org/download/nginx-${version}.tar.gz";
+    sha256 = "1ziv3xargxhxycd5hp6r3r5mww54nvvydiywcpsamg3i9r3jzxyi";
+  };
+
+  rtmpModule = fetchFromGitHub {
+    owner = "arut";
+    repo = "nginx-rtmp-module";
+    rev = "refs/tags/v1.2.2";
+    sha256 = "sha256-0Gz8Hut7hxP3Tb9/ZTbqMHdts1Cshy3YhH4EMblehXg=";  # Verify and update the sha256
+  };
+
+  buildInputs = [ openssl pcre zlib libxcrypt ];
+
+  configureFlags = [
+    "--with-http_ssl_module "
+    "--add-module=${rtmpModule}"
+  ];
+  cf = lib.concatStrings configureFlags;
+
+  buildPhase = ''
+    ./configure ${cf}
+    make
+  '';
+
+  installPhase = ''
+    make install DESTDIR=$out
+  '';
+
+  meta = with lib; {
+    description = "NGINX with nginx-rtmp-module";
+    homepage = "https://github.com/arut/nginx-rtmp-module";
+    license = licenses.bsd2;
+    maintainers = with maintainers; [ delirehberi ];
+    platforms = platforms.unix;
+  };
+}
+

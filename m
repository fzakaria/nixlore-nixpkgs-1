From: "Emre YILMAZ" <z@emre.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] Add Nginx with RTMP module
Date: Mon, 20 May 2024 23:44:09 +0000
Message-ID: <313261.patch.8f053f68ac3e@nixpkgs.nixlore.dev>
In-Reply-To: <313261@nixpkgs.nixlore.dev>
References: <313261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313261/commits/8f053f68ac3e855e788d4f8cd39c760600c05938
X-GitHub-Login: delirehberi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/nginx-rtmp/default.nix | 44 +++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix     |  1 +
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/servers/nginx-rtmp/default.nix

diff --git a/pkgs/servers/nginx-rtmp/default.nix b/pkgs/servers/nginx-rtmp/default.nix
new file mode 100644
index 000000000000..eb529fda96eb
--- /dev/null
+++ b/pkgs/servers/nginx-rtmp/default.nix
@@ -0,0 +1,44 @@
+{ pkgs ? import <nixpkgs> {} }:
+
+pkgs.stdenv.mkDerivation rec {
+  pname = "nginx-rtmp";
+  version = "1.21.4";  # Set the desired Nginx version
+
+  src = pkgs.fetchurl {
+    url = "http://nginx.org/download/nginx-${version}.tar.gz";
+    sha256 = "1ziv3xargxhxycd5hp6r3r5mww54nvvydiywcpsamg3i9r3jzxyi";
+  };
+
+  rtmpModule = pkgs.fetchFromGitHub {
+    owner = "arut";
+    repo = "nginx-rtmp-module";
+    rev = "refs/tags/v1.2.2";
+    sha256 = "sha256-0Gz8Hut7hxP3Tb9/ZTbqMHdts1Cshy3YhH4EMblehXg=";  # Verify and update the sha256
+  };
+
+  buildInputs = [ pkgs.openssl pkgs.pcre pkgs.zlib pkgs.libxcrypt ];
+
+  configureFlags = [
+    "--with-http_ssl_module "
+    "--add-module=${rtmpModule}"
+  ];
+  cf = pkgs.lib.concatStrings configureFlags;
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
+  meta = with pkgs.lib; {
+    description = "NGINX with nginx-rtmp-module";
+    homepage = "https://github.com/arut/nginx-rtmp-module";
+    license = licenses.bsd2;
+    maintainers = with maintainers; [ workouse ];
+    platforms = platforms.unix;
+  };
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ce162c99e57e..f84465bf8af7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -41069,4 +41069,5 @@ with pkgs;
   dillo = callPackage ../by-name/di/dillo/package.nix {
     fltk = fltk13;
   };
+  nginx-rtmp = callPackage ../servers/nginx-rtmp { };
 }

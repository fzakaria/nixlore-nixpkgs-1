From: "D3vil0p3r" <vozaanthony@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libewf-legacy: migrate to by-name
Date: Sun, 11 Feb 2024 02:13:28 +0000
Message-ID: <287912.patch.689507e1e0ec@nixpkgs.nixlore.dev>
In-Reply-To: <287912@nixpkgs.nixlore.dev>
References: <287912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287912/commits/689507e1e0ec674cc8364a21e294f1e0910c24b0
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libewf-legacy/package.nix     | 32 +++++++++++++++++++
 .../libraries/libewf-legacy/default.nix       | 32 -------------------
 2 files changed, 32 insertions(+), 32 deletions(-)
 create mode 100644 pkgs/by-name/li/libewf-legacy/package.nix
 delete mode 100644 pkgs/development/libraries/libewf-legacy/default.nix

diff --git a/pkgs/by-name/li/libewf-legacy/package.nix b/pkgs/by-name/li/libewf-legacy/package.nix
new file mode 100644
index 000000000000..4cfbceb0089c
--- /dev/null
+++ b/pkgs/by-name/li/libewf-legacy/package.nix
@@ -0,0 +1,32 @@
+{ lib
+, fetchurl
+, fetchpatch
+, stdenv
+, zlib
+, openssl
+, libuuid
+, pkg-config
+, bzip2
+}:
+
+stdenv.mkDerivation rec {
+  pname = "libewf-ewf";
+  version = "20140814";
+
+  src = fetchurl {
+    url = "https://github.com/libyal/libewf-legacy/releases/download/${version}/libewf-${version}.tar.gz";
+    hash = "sha256-OM3QXwnaIDeo66UNjzmu6to53SxgCMn/rE9VTPlX5BQ=";
+  };
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ zlib openssl libuuid ]
+    ++ lib.optionals stdenv.isDarwin [ bzip2 ];
+
+  meta = {
+    description = "Legacy library for support of the Expert Witness Compression Format";
+    homepage = "https://sourceforge.net/projects/libewf/";
+    license = lib.licenses.lgpl3;
+    maintainers = with lib.maintainers; [ d3vil0p3r ];
+    platforms = lib.platforms.unix;
+  };
+}
diff --git a/pkgs/development/libraries/libewf-legacy/default.nix b/pkgs/development/libraries/libewf-legacy/default.nix
deleted file mode 100644
index 4cfbceb0089c..000000000000
--- a/pkgs/development/libraries/libewf-legacy/default.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{ lib
-, fetchurl
-, fetchpatch
-, stdenv
-, zlib
-, openssl
-, libuuid
-, pkg-config
-, bzip2
-}:
-
-stdenv.mkDerivation rec {
-  pname = "libewf-ewf";
-  version = "20140814";
-
-  src = fetchurl {
-    url = "https://github.com/libyal/libewf-legacy/releases/download/${version}/libewf-${version}.tar.gz";
-    hash = "sha256-OM3QXwnaIDeo66UNjzmu6to53SxgCMn/rE9VTPlX5BQ=";
-  };
-
-  nativeBuildInputs = [ pkg-config ];
-  buildInputs = [ zlib openssl libuuid ]
-    ++ lib.optionals stdenv.isDarwin [ bzip2 ];
-
-  meta = {
-    description = "Legacy library for support of the Expert Witness Compression Format";
-    homepage = "https://sourceforge.net/projects/libewf/";
-    license = lib.licenses.lgpl3;
-    maintainers = with lib.maintainers; [ d3vil0p3r ];
-    platforms = lib.platforms.unix;
-  };
-}

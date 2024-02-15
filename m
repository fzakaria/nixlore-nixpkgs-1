From: "Tochiaha" <tochipreciousahan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/18] ophcrack: init at 3.8.0
Date: Thu, 15 Feb 2024 07:29:38 +0000
Message-ID: <288975.patch.b05ca7c51970@nixpkgs.nixlore.dev>
In-Reply-To: <288975@nixpkgs.nixlore.dev>
References: <288975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288975/commits/b05ca7c519707b65711a057ca20b8d2f32bb3560
X-GitHub-Login: Tochiaha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/ophcrack/default.nix  | 58 +++++++++++++++++++++++
 pkgs/tools/security/ophcrack/ophcrack.nix | 58 -----------------------
 2 files changed, 58 insertions(+), 58 deletions(-)
 create mode 100644 pkgs/tools/security/ophcrack/default.nix
 delete mode 100644 pkgs/tools/security/ophcrack/ophcrack.nix

diff --git a/pkgs/tools/security/ophcrack/default.nix b/pkgs/tools/security/ophcrack/default.nix
new file mode 100644
index 000000000000..89ca4df3e8d4
--- /dev/null
+++ b/pkgs/tools/security/ophcrack/default.nix
@@ -0,0 +1,58 @@
+{ lib
+, stdenv
+, fetchFromGitLab
+, autoreconfHook
+, libtool
+, zlib
+, openssl
+, freetype
+, fontconfig
+, libpthreadstubs
+, gcc
+, makeWrapper
+, pkg-config
+, expat
+, qtcharts
+, wrapQtAppsHook
+, cmake
+}:
+
+stdenv.mkDerivation rec {
+  pname = "ophcrack";
+  version = "3.8.0-3";
+
+  src = fetchFromGitLab {
+    domain = "salsa.debian.org";
+    owner = "pkg-security-team";
+    repo = "ophcrack";
+    rev = "debian/${version}";
+    hash = "sha256-94zEr7aBeqMjy5Ma50W3qv1S5yx090bYuTieoZaXFcc=";
+  };
+
+ buildInputs = [ pkg-config zlib openssl freetype fontconfig libpthreadstubs gcc expat qtcharts ];
+ 
+ nativeBuildInputs = [ autoreconfHook libtool wrapQtAppsHook];
+
+ configPhase = ''
+   CFLAGS="-I/usr/include/libxml2/libxml"
+    ./configure
+ '';
+
+ buildPhase = ''
+   make
+ '';
+
+ installPhase = ''
+   make install
+ '';
+
+  meta = with lib; {
+    description = "Ophcrack packaging";
+    homepage = "https://salsa.debian.org/pkg-security-team/ophcrack";
+    changelog = "https://salsa.debian.org/pkg-security-team/ophcrack/-/blob/${src.rev}/ChangeLog";
+    license = with licenses; [ openssl gpl2Only ];
+    maintainers = with maintainers; [ tochiaha ];
+    mainProgram = "ophcrack";
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/tools/security/ophcrack/ophcrack.nix b/pkgs/tools/security/ophcrack/ophcrack.nix
deleted file mode 100644
index 89ca4df3e8d4..000000000000
--- a/pkgs/tools/security/ophcrack/ophcrack.nix
+++ /dev/null
@@ -1,58 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitLab
-, autoreconfHook
-, libtool
-, zlib
-, openssl
-, freetype
-, fontconfig
-, libpthreadstubs
-, gcc
-, makeWrapper
-, pkg-config
-, expat
-, qtcharts
-, wrapQtAppsHook
-, cmake
-}:
-
-stdenv.mkDerivation rec {
-  pname = "ophcrack";
-  version = "3.8.0-3";
-
-  src = fetchFromGitLab {
-    domain = "salsa.debian.org";
-    owner = "pkg-security-team";
-    repo = "ophcrack";
-    rev = "debian/${version}";
-    hash = "sha256-94zEr7aBeqMjy5Ma50W3qv1S5yx090bYuTieoZaXFcc=";
-  };
-
- buildInputs = [ pkg-config zlib openssl freetype fontconfig libpthreadstubs gcc expat qtcharts ];
- 
- nativeBuildInputs = [ autoreconfHook libtool wrapQtAppsHook];
-
- configPhase = ''
-   CFLAGS="-I/usr/include/libxml2/libxml"
-    ./configure
- '';
-
- buildPhase = ''
-   make
- '';
-
- installPhase = ''
-   make install
- '';
-
-  meta = with lib; {
-    description = "Ophcrack packaging";
-    homepage = "https://salsa.debian.org/pkg-security-team/ophcrack";
-    changelog = "https://salsa.debian.org/pkg-security-team/ophcrack/-/blob/${src.rev}/ChangeLog";
-    license = with licenses; [ openssl gpl2Only ];
-    maintainers = with maintainers; [ tochiaha ];
-    mainProgram = "ophcrack";
-    platforms = platforms.all;
-  };
-}

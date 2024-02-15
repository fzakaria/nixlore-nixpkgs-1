From: "Tochiaha" <tochipreciousahan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/18] ophcrack: init at 3.8.0
Date: Thu, 15 Feb 2024 07:29:28 +0000
Message-ID: <288975.patch.2c0551177198@nixpkgs.nixlore.dev>
In-Reply-To: <288975@nixpkgs.nixlore.dev>
References: <288975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288975/commits/2c0551177198debefcbafc49450985cd04246830
X-GitHub-Login: Tochiaha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/ophcrack/package.nix | 59 ++++++++++++++++++++++++++++
 1 file changed, 59 insertions(+)
 create mode 100644 pkgs/by-name/op/ophcrack/package.nix

diff --git a/pkgs/by-name/op/ophcrack/package.nix b/pkgs/by-name/op/ophcrack/package.nix
new file mode 100644
index 000000000000..c2d3a5ead0ee
--- /dev/null
+++ b/pkgs/by-name/op/ophcrack/package.nix
@@ -0,0 +1,59 @@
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
+, qtbase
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
+ nativeBuildInputs = [ autoreconfHook libtool wrapQtAppsHook ];
+
+ buildInputs = [ pkg-config zlib openssl freetype fontconfig libpthreadstubs gcc expat qtcharts qtbase ];
+
+ configPhase = ''
+   CFLAGS="-I/usr/include/libxml2/libxml/"
+    ./config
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

From: "Tochiaha" <tochipreciousahan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/18] ophcrack: init at 3.8.0
Date: Thu, 15 Feb 2024 07:29:36 +0000
Message-ID: <288975.patch.1f01bb1ae5fc@nixpkgs.nixlore.dev>
In-Reply-To: <288975@nixpkgs.nixlore.dev>
References: <288975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288975/commits/1f01bb1ae5fc05dd7fe225d3f228d64dc970c2b1
X-GitHub-Login: Tochiaha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/ophcrack/ophcrack.nix | 58 +++++++++++++++++++++++
 1 file changed, 58 insertions(+)
 create mode 100644 pkgs/tools/security/ophcrack/ophcrack.nix

diff --git a/pkgs/tools/security/ophcrack/ophcrack.nix b/pkgs/tools/security/ophcrack/ophcrack.nix
new file mode 100644
index 000000000000..89ca4df3e8d4
--- /dev/null
+++ b/pkgs/tools/security/ophcrack/ophcrack.nix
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

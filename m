From: "Tochiaha" <tochipreciousahan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/18] ophcrack: init at 3.8.0
Date: Thu, 15 Feb 2024 07:29:43 +0000
Message-ID: <288975.patch.0f6ce3c4f90a@nixpkgs.nixlore.dev>
In-Reply-To: <288975@nixpkgs.nixlore.dev>
References: <288975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288975/commits/0f6ce3c4f90af6e329ac0b55c116e41956f46d4a
X-GitHub-Login: Tochiaha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/ophcrack/package.nix     | 53 ++++++++++++++++++++++
 pkgs/tools/security/ophcrack/default.nix | 57 ------------------------
 2 files changed, 53 insertions(+), 57 deletions(-)
 create mode 100644 pkgs/by-name/op/ophcrack/package.nix
 delete mode 100644 pkgs/tools/security/ophcrack/default.nix

diff --git a/pkgs/by-name/op/ophcrack/package.nix b/pkgs/by-name/op/ophcrack/package.nix
new file mode 100644
index 000000000000..696a857f113c
--- /dev/null
+++ b/pkgs/by-name/op/ophcrack/package.nix
@@ -0,0 +1,53 @@
+ { lib
+ , stdenv
+ , fetchFromGitLab
+ , libsForQt5
+ , autoreconfHook
+ , libtool
+ , zlib
+ , openssl
+ , freetype
+ , fontconfig
+ , gcc
+ , makeWrapper
+ , pkg-config
+ , expat
+ , cmake
+ }:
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
+  nativeBuildInputs = [ autoreconfHook libtool libsForQt5.wrapQtAppsHook ];
+  buildInputs = [ pkg-config zlib openssl freetype fontconfig libsForQt5.qtcharts gcc expat ]; 
+  dontWrapQtApps = true;
+  configureFlags = [ "CFLAGS=-I/usr/include/libxml2/libxml, --enable-gui" ];
+
+  buildPhase = ''
+    make
+  '';
+
+  postBuild = ''
+    wrapQtApp "$out/bin/ophcrack" 
+    qtWrapperArgs = [ "--prefix PATH : $/out/bin/ophcrack"]
+  '';
+
+  meta = with lib; {
+    description = "Password cracker based on the faster time-memory trade-off. With MySQL and Cisco PIX Algorithm patches";
+    homepage = "https://ophcrack.sourceforge.io";
+    changelog = "https://salsa.debian.org/pkg-security-team/ophcrack/-/blob/${src.rev}/ChangeLog";
+    license = with licenses; [ openssl gpl2Only ];
+    maintainers = with maintainers; [ tochiaha ];
+    mainProgram = "ophcrack";
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/tools/security/ophcrack/default.nix b/pkgs/tools/security/ophcrack/default.nix
deleted file mode 100644
index 66fc44cb0214..000000000000
--- a/pkgs/tools/security/ophcrack/default.nix
+++ /dev/null
@@ -1,57 +0,0 @@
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
- nativeBuildInputs = [ autoreconfHook libtool wrapQtAppsHook ];
- dontWrapQtApps = true;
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

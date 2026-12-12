From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] albert: fix build with qt 6.12.1
Date: Sat, 12 Dec 2026 16:13:28 +0000
Message-ID: <601413.patch.55043427ab42@nixpkgs.nixlore.dev>
In-Reply-To: <601413@nixpkgs.nixlore.dev>
References: <601413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601413/commits/55043427ab42e335bea65e9866fd2cd9dd7e4513
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../al/albert/0001-fix-add-qfileinfo-header.patch    | 12 ++++++++++++
 pkgs/by-name/al/albert/package.nix                   |  7 +++++++
 2 files changed, 19 insertions(+)
 create mode 100644 pkgs/by-name/al/albert/0001-fix-add-qfileinfo-header.patch

diff --git a/pkgs/by-name/al/albert/0001-fix-add-qfileinfo-header.patch b/pkgs/by-name/al/albert/0001-fix-add-qfileinfo-header.patch
new file mode 100644
index 000000000000..3228d268e183
--- /dev/null
+++ b/pkgs/by-name/al/albert/0001-fix-add-qfileinfo-header.patch
@@ -0,0 +1,12 @@
+diff --git a/src/icon/filetypeicon.cpp b/src/icon/filetypeicon.cpp
+index 672a2683..13129224 100644
+--- a/src/icon/filetypeicon.cpp
++++ b/src/icon/filetypeicon.cpp
+@@ -3,6 +3,7 @@
+ #include "filetypeicon.h"
+ #include "systemutil.h"
+ #include <QFileIconProvider>
++#include <QFileInfo>
+ static QFileIconProvider qfip;
+ using namespace Qt::StringLiterals;
+ using namespace albert;
diff --git a/pkgs/by-name/al/albert/package.nix b/pkgs/by-name/al/albert/package.nix
index 7d8edfeb9c7b..a703f6c5dcdc 100644
--- a/pkgs/by-name/al/albert/package.nix
+++ b/pkgs/by-name/al/albert/package.nix
@@ -25,6 +25,13 @@ stdenv.mkDerivation (finalAttrs: {
     fetchSubmodules = true;
   };
 
+  patches = [
+    # Fix build with Qt 6.12.1. See:
+    # - https://github.com/albertlauncher/albert/issues/1660
+    # - https://github.com/albertlauncher/albert/pull/1661
+    ./0001-fix-add-qfileinfo-header.patch
+  ];
+
   nativeBuildInputs = [
     cmake
     pkg-config

From: "laalsaas" <laalsaas@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] q5go: init at 2.1.3
Date: Sat, 30 Mar 2024 21:28:41 +0000
Message-ID: <300324.patch.ebace4b0e076@nixpkgs.nixlore.dev>
In-Reply-To: <300324@nixpkgs.nixlore.dev>
References: <300324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300324/commits/ebace4b0e076934c3c4f2399653e088ea0d2553b
X-GitHub-Login: laalsaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../q5/q5go/0001-remove-bogus-qtchooser.patch | 36 +++++++++++++++++
 pkgs/by-name/q5/q5go/package.nix              | 40 +++++++++++++++++++
 2 files changed, 76 insertions(+)
 create mode 100644 pkgs/by-name/q5/q5go/0001-remove-bogus-qtchooser.patch
 create mode 100644 pkgs/by-name/q5/q5go/package.nix

diff --git a/pkgs/by-name/q5/q5go/0001-remove-bogus-qtchooser.patch b/pkgs/by-name/q5/q5go/0001-remove-bogus-qtchooser.patch
new file mode 100644
index 000000000000..4672c980d81e
--- /dev/null
+++ b/pkgs/by-name/q5/q5go/0001-remove-bogus-qtchooser.patch
@@ -0,0 +1,36 @@
+commit f7955a501474b1dd7873b46b8c4616ca99f9b673 (HEAD -> master)
+Author: laalsaas <laalsaas@systemli.org>
+Date:   Sat Mar 30 21:59:07 2024 +0100
+
+    remove bogus qtchooser
+
+diff --git a/configure.ac b/configure.ac
+index 3ba294d..9c1149e 100644
+--- a/configure.ac
++++ b/configure.ac
+@@ -58,25 +58,6 @@ if test -z "$RCC" ; then
+     AC_MSG_ERROR([Cannot find 'rcc'])
+ fi
+ 
+-AC_PATH_PROG(qtchooser, qtchooser, , $PATH:$QTDIR/bin)
+-if test -z "QTCHOOSER" ; then
+-    AC_MSG_ERROR([Cannot find 'qtchooser'])
+-else
+-    QT_LABELS="$(qtchooser -list-versions)"
+-    if grep -q "qt5" <<< "$QT_LABELS" ; then
+-        QT5_NAME="qt5"
+-    elif grep -q "5-64" <<< "$QT_LABELS" ; then
+-        QT5_NAME="5-64"
+-    elif grep -q "5" <<< "$QT_LABELS" ; then
+-        QT5_NAME="5"
+-    else
+-        AC_MSG_ERROR([Cannot find a version of 'qt5' within 'qtchooser'])
+-    fi
+-    MOC="qtchooser -run-tool=moc -qt=$QT5_NAME"
+-    UIC="qtchooser -run-tool=uic -qt=$QT5_NAME"
+-    RCC="qtchooser -run-tool=rcc -qt=$QT5_NAME"
+-fi
+-
+ CXXFLAGS="$CXXFLAGS $QT5_CFLAGS -fPIC"
+ 
+ AC_SUBST(QT5_LIBS)
diff --git a/pkgs/by-name/q5/q5go/package.nix b/pkgs/by-name/q5/q5go/package.nix
new file mode 100644
index 000000000000..5aca9f401731
--- /dev/null
+++ b/pkgs/by-name/q5/q5go/package.nix
@@ -0,0 +1,40 @@
+{ stdenv
+, lib
+, fetchFromGitHub
+, pkg-config
+, libsForQt5
+, autoreconfHook
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "q5go";
+  version = "2.1.3";
+  src = fetchFromGitHub {
+    owner = "bernds";
+    repo = "q5Go";
+    rev = "q5go-${finalAttrs.version}";
+    hash = "sha256-MQ/FqAsBnQVaP9VDbFfEbg5ymteb/NSX4nS8YG49HXU=";
+  };
+
+  patches = [
+    ./0001-remove-bogus-qtchooser.patch
+  ];
+  buildInputs = with libsForQt5; [
+    qtbase
+    qtsvg
+    qtmultimedia
+  ];
+  nativeBuildInputs = [
+    libsForQt5.wrapQtAppsHook
+    pkg-config
+    autoreconfHook
+  ];
+
+  meta = with lib; {
+    description = "A tool for Go players: SGF editor, analysis tool, game database and pattern search tool, IGS client";
+    license = licenses.gpl2Only;
+    maintainers = with maintainers; [ laalsaas ];
+    mainProgram = "q5go";
+    platforms = platforms.all;
+  };
+})

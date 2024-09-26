From: "alexyao2015" <33379584+alexyao2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] kdeApplications.koi: Fix changing theme and icons
Date: Thu, 26 Sep 2024 05:17:19 +0000
Message-ID: <344580.patch.ae94af3add8f@nixpkgs.nixlore.dev>
In-Reply-To: <344580@nixpkgs.nixlore.dev>
References: <344580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344580/commits/ae94af3add8f90e01e26669244b895ae2763462d
X-GitHub-Login: alexyao2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/third-party/koi/default.nix          | 13 ++++++-
 ...01-plasmastyle.cpp-Use-relative-path.patch | 25 ++++++++++++++
 ...ns.cpp-Use-configurable-libexec-path.patch | 34 +++++++++++++++++++
 3 files changed, 71 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/kde/third-party/koi/patches/0001-plasmastyle.cpp-Use-relative-path.patch
 create mode 100644 pkgs/kde/third-party/koi/patches/0002-icons.cpp-Use-configurable-libexec-path.patch

diff --git a/pkgs/kde/third-party/koi/default.nix b/pkgs/kde/third-party/koi/default.nix
index 1c1d3c92172b..67531e3e0b34 100644
--- a/pkgs/kde/third-party/koi/default.nix
+++ b/pkgs/kde/third-party/koi/default.nix
@@ -7,6 +7,7 @@
   kcoreaddons,
   kwidgetsaddons,
   wrapQtAppsHook,
+  plasma-workspace,
 }:
 stdenv.mkDerivation rec {
   pname = "koi";
@@ -19,8 +20,18 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-dhpuKIY/Xi62hzJlnVCIOF0k6uoQ3zH129fLq/r+Kmg";
   };
 
+  patches = [
+    ./patches/0001-plasmastyle.cpp-Use-relative-path.patch
+    ./patches/0002-icons.cpp-Use-configurable-libexec-path.patch
+  ];
+  postPatch = ''
+    sed -i "s|@plasma-changeicons@|${plasma-workspace}/libexec/plasma-changeicons|g" src/icons.cpp
+  '';
   # See https://github.com/baduhai/Koi/blob/master/development/Nix%20OS/dev.nix
-  sourceRoot = "source/src";
+  sourceRoot = "source";
+  preConfigure = ''
+    cd src
+  '';
   nativeBuildInputs = [
     cmake
     wrapQtAppsHook
diff --git a/pkgs/kde/third-party/koi/patches/0001-plasmastyle.cpp-Use-relative-path.patch b/pkgs/kde/third-party/koi/patches/0001-plasmastyle.cpp-Use-relative-path.patch
new file mode 100644
index 000000000000..864b782bfb31
--- /dev/null
+++ b/pkgs/kde/third-party/koi/patches/0001-plasmastyle.cpp-Use-relative-path.patch
@@ -0,0 +1,25 @@
+From ef6178446363682f969186c42443d95f98e06584 Mon Sep 17 00:00:00 2001
+From: alexyao2015 <33379584+alexyao2015@users.noreply.github.com>
+Date: Wed, 25 Sep 2024 23:17:47 -0500
+Subject: [PATCH 1/2] plasmastyle.cpp: Use relative path
+
+---
+ src/plasmastyle.cpp | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/src/plasmastyle.cpp b/src/plasmastyle.cpp
+index a266150..c86fd20 100644
+--- a/src/plasmastyle.cpp
++++ b/src/plasmastyle.cpp
+@@ -8,7 +8,7 @@ PlasmaStyle::PlasmaStyle()
+ void PlasmaStyle::setPlasmaStyle(QString plasmaStyle)
+ {
+     styleProcess = new QProcess;
+-    QString style = "/usr/bin/plasma-apply-desktoptheme";
++    QString style = "plasma-apply-desktoptheme";
+     QStringList styleArgs = {plasmaStyle};
+     styleProcess->start(style, styleArgs);
+     styleProcess->waitForFinished();
+-- 
+2.44.1
+
diff --git a/pkgs/kde/third-party/koi/patches/0002-icons.cpp-Use-configurable-libexec-path.patch b/pkgs/kde/third-party/koi/patches/0002-icons.cpp-Use-configurable-libexec-path.patch
new file mode 100644
index 000000000000..9300395bbd57
--- /dev/null
+++ b/pkgs/kde/third-party/koi/patches/0002-icons.cpp-Use-configurable-libexec-path.patch
@@ -0,0 +1,34 @@
+From 06fe9627757b94693bf9446124ba4b81a279d1d5 Mon Sep 17 00:00:00 2001
+From: alexyao2015 <33379584+alexyao2015@users.noreply.github.com>
+Date: Wed, 25 Sep 2024 23:18:21 -0500
+Subject: [PATCH 2/2] icons.cpp: Use configurable libexec path
+
+---
+ src/icons.cpp | 11 +----------
+ 1 file changed, 1 insertion(+), 10 deletions(-)
+
+diff --git a/src/icons.cpp b/src/icons.cpp
+index aa6aae9..a2564c4 100644
+--- a/src/icons.cpp
++++ b/src/icons.cpp
+@@ -9,16 +9,7 @@ void Icons::setIcons(QString iconTheme)
+ {
+     iconProcess = new QProcess;
+ 
+-    // locate plasma-changeicons program
+-    QString locateProgram = "whereis";
+-    QStringList programToLocate = {"plasma-changeicons"};
+-
+-    iconProcess->start(locateProgram, programToLocate);
+-    iconProcess->waitForFinished();
+-
+-    QString program(iconProcess->readAllStandardOutput());
+-    program.replace("plasma-changeicons: ", "");
+-    program.replace("\n", "");
++    QString program = "@plasma-changeicons@";
+ 
+     // apply the icon theme
+     QStringList arguments{iconTheme};
+-- 
+2.44.1
+

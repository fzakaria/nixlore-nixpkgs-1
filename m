From: "Sam Connelly" <myclevorname@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cemu-ti: Get patch upstream instead of in-tree
Date: Thu, 07 Nov 2024 23:57:27 +0000
Message-ID: <354358.patch.c2c97b383b0c@nixpkgs.nixlore.dev>
In-Reply-To: <354358@nixpkgs.nixlore.dev>
References: <354358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354358/commits/c2c97b383b0cd33dfd5a364f1216839a9c4b5abc
X-GitHub-Login: myclevorname
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yesterday or today, I learned that fetchpatch has the `relative`
attribute.
---
 pkgs/applications/science/math/cemu-ti/default.nix  | 10 +++++++---
 .../math/cemu-ti/resolve-ambiguous-constexpr.patch  | 13 -------------
 2 files changed, 7 insertions(+), 16 deletions(-)
 delete mode 100644 pkgs/applications/science/math/cemu-ti/resolve-ambiguous-constexpr.patch

diff --git a/pkgs/applications/science/math/cemu-ti/default.nix b/pkgs/applications/science/math/cemu-ti/default.nix
index 20a5f805f8ab..9c87a154744d 100644
--- a/pkgs/applications/science/math/cemu-ti/default.nix
+++ b/pkgs/applications/science/math/cemu-ti/default.nix
@@ -1,6 +1,7 @@
 { stdenv
 , lib
 , fetchFromGitHub
+, fetchpatch
 , cmake
 , pkg-config
 , qt6
@@ -22,9 +23,12 @@ stdenv.mkDerivation (finalAttrs: {
   sourceRoot = "${finalAttrs.src.name}/gui/qt/";
 
   patches = [
-    # This is resolved upstream, but I can't apply the patch because the
-    # sourceRoot isn't set to the base of the Git repo.
-    ./resolve-ambiguous-constexpr.patch
+    (fetchpatch {
+      name = "resolve-ambiguous-constexpr.patch";
+      url = "https://github.com/CE-Programming/CEmu/commit/3e43e0358846f18d9246e9252d1fe0966aa26a14.diff";
+      hash = "sha256-W2H9Rz2zighez99T/PbA3v+Eer5nZEjXXx/r2gyKh6k=";
+      relative = "gui/qt";
+    })
   ];
 
   nativeBuildInputs = [
diff --git a/pkgs/applications/science/math/cemu-ti/resolve-ambiguous-constexpr.patch b/pkgs/applications/science/math/cemu-ti/resolve-ambiguous-constexpr.patch
deleted file mode 100644
index 572fffc062e0..000000000000
--- a/pkgs/applications/science/math/cemu-ti/resolve-ambiguous-constexpr.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/mainwindow.cpp b/mainwindow.cpp
-index f03a743e..70c29a45 100644
---- a/mainwindow.cpp
-+++ b/mainwindow.cpp
-@@ -970,7 +970,7 @@ void MainWindow::showEvent(QShowEvent *e) {
- DockWidget *MainWindow::redistributeFindDock(const QPoint &pos) {
-     QWidget *child = childAt(pos);
-     if (QTabBar *tabBar = findSelfOrParent<QTabBar *>(child)) {
--        child = childAt({pos.x(), tabBar->mapTo(this, QPoint{}).y() - 1});
-+        child = childAt(QPoint({pos.x(), tabBar->mapTo(this, QPoint{}).y() - 1}));
-     }
-     return findSelfOrParent<DockWidget *>(child);
- }

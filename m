From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages.kservice: don't overresolve symlinks when generating sycoca
Date: Sun, 31 Mar 2024 07:40:14 +0000
Message-ID: <300436.patch.61253f0d4f73@nixpkgs.nixlore.dev>
In-Reply-To: <300436@nixpkgs.nixlore.dev>
References: <300436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300436/commits/61253f0d4f739e26baaac01327fa44e1497738c5
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This revives the patch we were applying to KF5, but slightly cleaner.
---
 pkgs/kde/frameworks/kservice/default.nix           |  4 +++-
 .../kservice/dont-overresolve-symlinks.patch       | 14 ++++++++++++++
 2 files changed, 17 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/kde/frameworks/kservice/dont-overresolve-symlinks.patch

diff --git a/pkgs/kde/frameworks/kservice/default.nix b/pkgs/kde/frameworks/kservice/default.nix
index 7451647081e5..4ad8a88a705c 100644
--- a/pkgs/kde/frameworks/kservice/default.nix
+++ b/pkgs/kde/frameworks/kservice/default.nix
@@ -4,8 +4,10 @@ mkKdeDerivation {
 
   patches = [
     # follow symlinks when generating sycoca
-    # FIXME(later): upstream
     ./qdiriterator-follow-symlinks.patch
+    # but not too much
+    ./dont-overresolve-symlinks.patch
+    # FIXME(later): upstream?
   ];
   meta.mainProgram = "kbuildsycoca6";
 }
diff --git a/pkgs/kde/frameworks/kservice/dont-overresolve-symlinks.patch b/pkgs/kde/frameworks/kservice/dont-overresolve-symlinks.patch
new file mode 100644
index 000000000000..5eb577d42631
--- /dev/null
+++ b/pkgs/kde/frameworks/kservice/dont-overresolve-symlinks.patch
@@ -0,0 +1,14 @@
+diff --git a/src/sycoca/vfolder_menu.cpp b/src/sycoca/vfolder_menu.cpp
+index 12313911..b364e44a 100644
+--- a/src/sycoca/vfolder_menu.cpp
++++ b/src/sycoca/vfolder_menu.cpp
+@@ -399,7 +399,8 @@ QString VFolderMenu::absoluteDir(const QString &_dir, const QString &baseDir, bo
+     }
+ 
+     if (!relative) {
+-        QString resolved = QDir(dir).canonicalPath();
++        // Nixpkgs: don't resolve symlinks here, or things get confused when the targets move around
++        QString resolved = QDir(dir).absolutePath();
+         if (!resolved.isEmpty()) {
+             dir = resolved;
+         }

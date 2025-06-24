From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] morewaita-icon-theme: 48.1 -> 48.2
Date: Tue, 24 Jun 2025 10:47:14 +0000
Message-ID: <419521.patch.867b22d69876@nixpkgs.nixlore.dev>
In-Reply-To: <419521@nixpkgs.nixlore.dev>
References: <419521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419521/commits/867b22d69876c3c130e6506df337f573deca66b5
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/somepaulo/MoreWaita/compare/v48.1...v48.2

This version requires an unmerged patch to avoid the `noBrokenSymlinks` error
---
 .../fix-broken-symlinks.patch                 | 48 +++++++++++++++++++
 .../mo/morewaita-icon-theme/package.nix       |  9 +++-
 2 files changed, 55 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/mo/morewaita-icon-theme/fix-broken-symlinks.patch

diff --git a/pkgs/by-name/mo/morewaita-icon-theme/fix-broken-symlinks.patch b/pkgs/by-name/mo/morewaita-icon-theme/fix-broken-symlinks.patch
new file mode 100644
index 000000000000..4c7e42f4afb6
--- /dev/null
+++ b/pkgs/by-name/mo/morewaita-icon-theme/fix-broken-symlinks.patch
@@ -0,0 +1,48 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Kenichi Kamiya <kachick1@gmail.com>
+Date: Sun, 15 Jun 2025 10:35:51 +0900
+Subject: [PATCH] Fix broken symlinks
+
+---
+ scalable/apps/gnome-character-map.svg    | 2 +-
+ symbolic/apps/pamac-manager-symbolic.svg | 2 +-
+ symbolic/apps/pamac-symbolic.svg         | 2 +-
+ symbolic/apps/pamac-updater-symbolic.svg | 2 +-
+ 4 files changed, 4 insertions(+), 4 deletions(-)
+
+diff --git a/scalable/apps/gnome-character-map.svg b/scalable/apps/gnome-character-map.svg
+index f04d4679adb66b897b42396e75896f4c46199c24..d400f7677eefaa10db958bb324247825d8c3578e 120000
+--- a/scalable/apps/gnome-character-map.svg
++++ b/scalable/apps/gnome-character-map.svg
+@@ -1 +1 @@
+-accessories-character-map.svg
+\ No newline at end of file
++../legacy/accessories-character-map.svg
+\ No newline at end of file
+diff --git a/symbolic/apps/pamac-manager-symbolic.svg b/symbolic/apps/pamac-manager-symbolic.svg
+index 758557a5c791b43de172d29f466fe6b6cb9d5207..106458e72401668bca4b9457cd6c2eff9ea7e4e2 120000
+--- a/symbolic/apps/pamac-manager-symbolic.svg
++++ b/symbolic/apps/pamac-manager-symbolic.svg
+@@ -1 +1 @@
+-system-software-install-symbolic.svg
+\ No newline at end of file
++../legacy/system-software-install-symbolic.svg
+\ No newline at end of file
+diff --git a/symbolic/apps/pamac-symbolic.svg b/symbolic/apps/pamac-symbolic.svg
+index 758557a5c791b43de172d29f466fe6b6cb9d5207..106458e72401668bca4b9457cd6c2eff9ea7e4e2 120000
+--- a/symbolic/apps/pamac-symbolic.svg
++++ b/symbolic/apps/pamac-symbolic.svg
+@@ -1 +1 @@
+-system-software-install-symbolic.svg
+\ No newline at end of file
++../legacy/system-software-install-symbolic.svg
+\ No newline at end of file
+diff --git a/symbolic/apps/pamac-updater-symbolic.svg b/symbolic/apps/pamac-updater-symbolic.svg
+index 758557a5c791b43de172d29f466fe6b6cb9d5207..106458e72401668bca4b9457cd6c2eff9ea7e4e2 120000
+--- a/symbolic/apps/pamac-updater-symbolic.svg
++++ b/symbolic/apps/pamac-updater-symbolic.svg
+@@ -1 +1 @@
+-system-software-install-symbolic.svg
+\ No newline at end of file
++../legacy/system-software-install-symbolic.svg
+\ No newline at end of file
diff --git a/pkgs/by-name/mo/morewaita-icon-theme/package.nix b/pkgs/by-name/mo/morewaita-icon-theme/package.nix
index 74b7318caec5..66a8d865ae1a 100644
--- a/pkgs/by-name/mo/morewaita-icon-theme/package.nix
+++ b/pkgs/by-name/mo/morewaita-icon-theme/package.nix
@@ -8,15 +8,20 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "morewaita-icon-theme";
-  version = "48.1";
+  version = "48.2";
 
   src = fetchFromGitHub {
     owner = "somepaulo";
     repo = "MoreWaita";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-18jI4hADVHC/WCmMTlA+VBuZ1jNGSxL+lO3GwWDiNoU=";
+    hash = "sha256-eCMU5RNlqHN6tImGd2ur+rSC+kR5xQ8Zh4BaRgjBHVc=";
   };
 
+  patches = [
+    # Avoiding "ERROR: noBrokenSymlinks". ref: https://github.com/somepaulo/MoreWaita/pull/335
+    ./fix-broken-symlinks.patch
+  ];
+
   postPatch = ''
     patchShebangs install.sh
 

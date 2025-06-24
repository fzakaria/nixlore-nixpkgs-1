From: "awwpotato" <awwpotato@voidq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gitqlient: move to by-name
Date: Tue, 24 Jun 2025 01:17:38 +0000
Message-ID: <419422.patch.3b5c14a2c70c@nixpkgs.nixlore.dev>
In-Reply-To: <419422@nixpkgs.nixlore.dev>
References: <419422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419422/commits/3b5c14a2c70c086effd0da24f7365924f8fbf2a4
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../version-management/gitqlient/default.nix  | 46 -------------------
 pkgs/by-name/gi/gitqlient/package.nix         | 46 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 46 insertions(+), 48 deletions(-)
 delete mode 100644 pkgs/applications/version-management/gitqlient/default.nix
 create mode 100644 pkgs/by-name/gi/gitqlient/package.nix

diff --git a/pkgs/applications/version-management/gitqlient/default.nix b/pkgs/applications/version-management/gitqlient/default.nix
deleted file mode 100644
index 2dd1b4973ad3..000000000000
--- a/pkgs/applications/version-management/gitqlient/default.nix
+++ /dev/null
@@ -1,46 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  libsForQt5,
-  gitUpdater,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "gitqlient";
-  version = "1.6.3";
-
-  src = fetchFromGitHub {
-    owner = "francescmm";
-    repo = "gitqlient";
-    rev = "v${finalAttrs.version}";
-    fetchSubmodules = true;
-    hash = "sha256-gfWky5KTSj+5FC++QIVTJbrDOYi/dirTzs6LvTnO74A=";
-  };
-
-  nativeBuildInputs = [
-    libsForQt5.qmake
-    libsForQt5.wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    libsForQt5.qtwebengine
-  ];
-
-  qmakeFlags = [
-    "GitQlient.pro"
-  ];
-
-  passthru.updateScript = gitUpdater {
-    rev-prefix = "v";
-  };
-
-  meta = {
-    homepage = "https://github.com/francescmm/GitQlient";
-    description = "Multi-platform Git client written with Qt";
-    license = lib.licenses.lgpl2Plus;
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ romildo ];
-    mainProgram = "gitqlient";
-  };
-})
diff --git a/pkgs/by-name/gi/gitqlient/package.nix b/pkgs/by-name/gi/gitqlient/package.nix
new file mode 100644
index 000000000000..2dd1b4973ad3
--- /dev/null
+++ b/pkgs/by-name/gi/gitqlient/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  libsForQt5,
+  gitUpdater,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "gitqlient";
+  version = "1.6.3";
+
+  src = fetchFromGitHub {
+    owner = "francescmm";
+    repo = "gitqlient";
+    rev = "v${finalAttrs.version}";
+    fetchSubmodules = true;
+    hash = "sha256-gfWky5KTSj+5FC++QIVTJbrDOYi/dirTzs6LvTnO74A=";
+  };
+
+  nativeBuildInputs = [
+    libsForQt5.qmake
+    libsForQt5.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    libsForQt5.qtwebengine
+  ];
+
+  qmakeFlags = [
+    "GitQlient.pro"
+  ];
+
+  passthru.updateScript = gitUpdater {
+    rev-prefix = "v";
+  };
+
+  meta = {
+    homepage = "https://github.com/francescmm/GitQlient";
+    description = "Multi-platform Git client written with Qt";
+    license = lib.licenses.lgpl2Plus;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ romildo ];
+    mainProgram = "gitqlient";
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 997ad375de49..03fb17ebc456 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3067,8 +3067,6 @@ with pkgs;
 
   gitlab-workhorse = callPackage ../by-name/gi/gitlab/gitlab-workhorse { };
 
-  gitqlient = callPackage ../applications/version-management/gitqlient { };
-
   glogg = libsForQt5.callPackage ../tools/text/glogg { };
 
   gmrender-resurrect = callPackage ../tools/networking/gmrender-resurrect {

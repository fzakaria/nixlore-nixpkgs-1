From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vnote: move to pkgs/by-name
Date: Tue, 02 Jul 2024 17:18:22 +0000
Message-ID: <324100.patch.6f3c3f0f2511@nixpkgs.nixlore.dev>
In-Reply-To: <324100@nixpkgs.nixlore.dev>
References: <324100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324100/commits/6f3c3f0f2511011c055af7a5a8caa76176c80ccd
X-GitHub-Login: Limosine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/vnote/default.nix | 49 ----------------------
 pkgs/by-name/vn/vnote/package.nix          | 43 +++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 -
 3 files changed, 43 insertions(+), 51 deletions(-)
 delete mode 100644 pkgs/applications/office/vnote/default.nix
 create mode 100644 pkgs/by-name/vn/vnote/package.nix

diff --git a/pkgs/applications/office/vnote/default.nix b/pkgs/applications/office/vnote/default.nix
deleted file mode 100644
index 30d4c3665075..000000000000
--- a/pkgs/applications/office/vnote/default.nix
+++ /dev/null
@@ -1,49 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, cmake
-, qtbase
-, qtwebengine
-, qtsvg
-, qttools
-, qt5compat
-, qtwayland
-, wrapQtAppsHook
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "vnote";
-  version = "3.18.0";
-
-  src = fetchFromGitHub {
-    owner = "vnotex";
-    repo = "vnote";
-    rev = "v${finalAttrs.version}";
-    fetchSubmodules = true;
-    hash = "sha256-OpQjMngSEnmtTMLXLllDlIzucdSLSqdFU4ZtPb7ytvQ=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    qtbase
-    qtwebengine
-    qtsvg
-    qttools
-    qt5compat
-    qtwayland
-  ];
-
-  meta = {
-    homepage = "https://vnotex.github.io/vnote";
-    description = "Pleasant note-taking platform";
-    mainProgram = "vnote";
-    changelog = "https://github.com/vnotex/vnote/releases/tag/${finalAttrs.src.rev}";
-    license = lib.licenses.lgpl3Plus;
-    maintainers = with lib.maintainers; [ AndersonTorres ];
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/by-name/vn/vnote/package.nix b/pkgs/by-name/vn/vnote/package.nix
new file mode 100644
index 000000000000..a787f4a09e4b
--- /dev/null
+++ b/pkgs/by-name/vn/vnote/package.nix
@@ -0,0 +1,43 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+, qt6
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "vnote";
+  version = "3.18.0";
+
+  src = fetchFromGitHub {
+    owner = "vnotex";
+    repo = "vnote";
+    rev = "v${finalAttrs.version}";
+    fetchSubmodules = true;
+    hash = "sha256-OpQjMngSEnmtTMLXLllDlIzucdSLSqdFU4ZtPb7ytvQ=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    qt6.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    qt6.qtbase
+    qt6.qtwebengine
+    qt6.qtsvg
+    qt6.qttools
+    qt6.qt5compat
+    qt6.qtwayland
+  ];
+
+  meta = {
+    homepage = "https://vnotex.github.io/vnote";
+    description = "Pleasant note-taking platform";
+    mainProgram = "vnote";
+    changelog = "https://github.com/vnotex/vnote/releases/tag/${finalAttrs.src.rev}";
+    license = lib.licenses.lgpl3Plus;
+    maintainers = with lib.maintainers; [ AndersonTorres ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 77739c76077c..07cdf9b7702c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -39861,8 +39861,6 @@ with pkgs;
     buildGoModule = buildGo122Module;
   };
 
-  vnote = qt6Packages.callPackage ../applications/office/vnote { };
-
   sshportal = callPackage ../servers/sshportal { };
 
   ssh-audit = callPackage ../tools/security/ssh-audit { };

From: "zendo" <linzway@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] notes: move to by-name
Date: Sat, 31 Aug 2024 13:07:52 +0000
Message-ID: <338613.patch.7bd29c7ddf2b@nixpkgs.nixlore.dev>
In-Reply-To: <338613@nixpkgs.nixlore.dev>
References: <338613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338613/commits/7bd29c7ddf2b6a14efe3a1c2432f2d38eb83b29b
X-GitHub-Login: zendo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/notes/default.nix | 51 ----------------------
 pkgs/by-name/no/notes/package.nix          | 49 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  4 --
 3 files changed, 49 insertions(+), 55 deletions(-)
 delete mode 100644 pkgs/applications/office/notes/default.nix
 create mode 100644 pkgs/by-name/no/notes/package.nix

diff --git a/pkgs/applications/office/notes/default.nix b/pkgs/applications/office/notes/default.nix
deleted file mode 100644
index 7f41ca33e3dc..000000000000
--- a/pkgs/applications/office/notes/default.nix
+++ /dev/null
@@ -1,51 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, cmake
-, wrapQtAppsHook
-, qtbase
-, qtdeclarative
-, Cocoa
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "notes";
-  version = "2.2.1";
-
-  src = fetchFromGitHub {
-    owner = "nuttyartist";
-    repo = "notes";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-ShChF87ysRoisKshY86kJTa3ZAiQhBOImuL8OsEqgBo=";
-    fetchSubmodules = true;
-  };
-
-  cmakeFlags = [ "-DUPDATE_CHECKER=OFF" ];
-
-  nativeBuildInputs = [
-    cmake
-    wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    qtbase
-    qtdeclarative
-  ] ++ lib.optionals stdenv.isDarwin [
-    Cocoa
-  ];
-
-  postInstall = lib.optionalString stdenv.isDarwin ''
-    mkdir $out/Applications
-    mv $out/bin/Notes.app $out/Applications
-  '';
-
-  meta = {
-    description = "Fast and beautiful note-taking app";
-    mainProgram = "notes";
-    downloadPage = "https://github.com/nuttyartist/notes";
-    homepage = "https://www.get-notes.com";
-    license = lib.licenses.mpl20;
-    maintainers = with lib.maintainers; [ zendo ];
-    platforms = lib.platforms.linux ++ lib.platforms.darwin;
-  };
-})
diff --git a/pkgs/by-name/no/notes/package.nix b/pkgs/by-name/no/notes/package.nix
new file mode 100644
index 000000000000..54219756c7ef
--- /dev/null
+++ b/pkgs/by-name/no/notes/package.nix
@@ -0,0 +1,49 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+, qt6
+, darwin
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "notes";
+  version = "2.2.1";
+
+  src = fetchFromGitHub {
+    owner = "nuttyartist";
+    repo = "notes";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-ShChF87ysRoisKshY86kJTa3ZAiQhBOImuL8OsEqgBo=";
+    fetchSubmodules = true;
+  };
+
+  cmakeFlags = [ "-DUPDATE_CHECKER=OFF" ];
+
+  nativeBuildInputs = [
+    cmake
+    qt6.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    qt6.qtbase
+    qt6.qtdeclarative
+  ] ++ lib.optionals stdenv.isDarwin [
+    darwin.apple_sdk.frameworks.Cocoa
+  ];
+
+  postInstall = lib.optionalString stdenv.isDarwin ''
+    mkdir $out/Applications
+    mv $out/bin/Notes.app $out/Applications
+  '';
+
+  meta = {
+    description = "Fast and beautiful note-taking app";
+    mainProgram = "notes";
+    downloadPage = "https://github.com/nuttyartist/notes";
+    homepage = "https://www.get-notes.com";
+    license = lib.licenses.mpl20;
+    maintainers = with lib.maintainers; [ zendo ];
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3c972e7862a8..521c6dd3c12b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10782,10 +10782,6 @@ with pkgs;
 
   notify-osd = callPackage ../applications/misc/notify-osd { };
 
-  notes = qt6Packages.callPackage ../applications/office/notes {
-    inherit (darwin.apple_sdk.frameworks) Cocoa;
-  };
-
   notes-up = callPackage ../applications/office/notes-up { };
 
   notify-osd-customizable = callPackage ../applications/misc/notify-osd-customizable { };

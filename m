From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] tuifimanager: migrate to by-name
Date: Thu, 04 Apr 2024 03:46:27 +0000
Message-ID: <301430.patch.3bdb11e52ad6@nixpkgs.nixlore.dev>
In-Reply-To: <301430@nixpkgs.nixlore.dev>
References: <301430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301430/commits/3bdb11e52ad6ac9d4ae25b29785258c093ae9d55
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../file-managers/tuifimanager/default.nix    | 47 -------------------
 pkgs/by-name/tu/tuifimanager/package.nix      | 47 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 47 insertions(+), 49 deletions(-)
 delete mode 100644 pkgs/applications/file-managers/tuifimanager/default.nix
 create mode 100644 pkgs/by-name/tu/tuifimanager/package.nix

diff --git a/pkgs/applications/file-managers/tuifimanager/default.nix b/pkgs/applications/file-managers/tuifimanager/default.nix
deleted file mode 100644
index a3c521344dfd..000000000000
--- a/pkgs/applications/file-managers/tuifimanager/default.nix
+++ /dev/null
@@ -1,47 +0,0 @@
-{ lib
-, python3
-, fetchFromGitHub
-}:
-
-python3.pkgs.buildPythonApplication rec {
-  pname = "tuifi-manager";
-  version = "3.3.5";
-  format = "pyproject";
-
-  src = fetchFromGitHub {
-    owner = "GiorgosXou";
-    repo = "TUIFIManager";
-    rev = "refs/tags/v.${version}";
-    hash = "sha256-O4cAHFurgF6QzpeAMoipX2/JywU1drZOTw/Ob9Pa8WQ=";
-  };
-
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace "Send2Trash == 1.8.0" "Send2Trash >= 1.8.0"
-  '';
-
-  nativeBuildInputs = [
-    python3.pkgs.setuptools
-    python3.pkgs.setuptools-scm
-  ];
-
-  propagatedBuildInputs = with python3.pkgs; [
-    send2trash
-    unicurses
-  ];
-  pythonImportsCheck = [ "TUIFIManager" ];
-
-  meta = with lib; {
-    description = "A cross-platform terminal-based termux-oriented file manager";
-    longDescription = ''
-      A cross-platform terminal-based termux-oriented file manager (and component),
-      meant to be used with a Uni-Curses project or as is. This project is mainly an
-      attempt to get more attention to the Uni-Curses project.
-    '';
-    homepage = "https://github.com/GiorgosXou/TUIFIManager";
-    changelog = "https://github.com/GiorgosXou/TUIFIManager/blob/${src.rev}/CHANGELOG.md";
-    license = licenses.gpl3Only;
-    maintainers = with maintainers; [ michaelBelsanti sigmanificient ];
-    mainProgram = "tuifi";
-  };
-}
diff --git a/pkgs/by-name/tu/tuifimanager/package.nix b/pkgs/by-name/tu/tuifimanager/package.nix
new file mode 100644
index 000000000000..a3c521344dfd
--- /dev/null
+++ b/pkgs/by-name/tu/tuifimanager/package.nix
@@ -0,0 +1,47 @@
+{ lib
+, python3
+, fetchFromGitHub
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "tuifi-manager";
+  version = "3.3.5";
+  format = "pyproject";
+
+  src = fetchFromGitHub {
+    owner = "GiorgosXou";
+    repo = "TUIFIManager";
+    rev = "refs/tags/v.${version}";
+    hash = "sha256-O4cAHFurgF6QzpeAMoipX2/JywU1drZOTw/Ob9Pa8WQ=";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace "Send2Trash == 1.8.0" "Send2Trash >= 1.8.0"
+  '';
+
+  nativeBuildInputs = [
+    python3.pkgs.setuptools
+    python3.pkgs.setuptools-scm
+  ];
+
+  propagatedBuildInputs = with python3.pkgs; [
+    send2trash
+    unicurses
+  ];
+  pythonImportsCheck = [ "TUIFIManager" ];
+
+  meta = with lib; {
+    description = "A cross-platform terminal-based termux-oriented file manager";
+    longDescription = ''
+      A cross-platform terminal-based termux-oriented file manager (and component),
+      meant to be used with a Uni-Curses project or as is. This project is mainly an
+      attempt to get more attention to the Uni-Curses project.
+    '';
+    homepage = "https://github.com/GiorgosXou/TUIFIManager";
+    changelog = "https://github.com/GiorgosXou/TUIFIManager/blob/${src.rev}/CHANGELOG.md";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ michaelBelsanti sigmanificient ];
+    mainProgram = "tuifi";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 397d9b42b817..fae598e73c32 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2966,8 +2966,6 @@ with pkgs;
 
   spaceFM = callPackage ../applications/file-managers/spacefm { };
 
-  tuifimanager = callPackage ../applications/file-managers/tuifimanager { };
-
   vifm = callPackage ../applications/file-managers/vifm { };
 
   vifm-full = vifm.override {

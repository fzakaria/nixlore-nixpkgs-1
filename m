From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/13] pipeworld: migrate to by-name
Date: Sun, 26 Nov 2023 23:58:40 +0000
Message-ID: <270301.patch.c836ec1597e3@nixpkgs.nixlore.dev>
In-Reply-To: <270301@nixpkgs.nixlore.dev>
References: <270301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270301/commits/c836ec1597e3de3f011daccd955cbeea6547d037
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pipeworld/package.nix     | 50 +++++++++++++++++++++++
 pkgs/desktops/arcan/pipeworld/default.nix | 50 -----------------------
 2 files changed, 50 insertions(+), 50 deletions(-)
 create mode 100644 pkgs/by-name/pi/pipeworld/package.nix
 delete mode 100644 pkgs/desktops/arcan/pipeworld/default.nix

diff --git a/pkgs/by-name/pi/pipeworld/package.nix b/pkgs/by-name/pi/pipeworld/package.nix
new file mode 100644
index 000000000000..9474535133fd
--- /dev/null
+++ b/pkgs/by-name/pi/pipeworld/package.nix
@@ -0,0 +1,50 @@
+{ lib
+, stdenvNoCC
+, fetchFromGitHub
+}:
+
+stdenvNoCC.mkDerivation (finalPackages: {
+  pname = "pipeworld";
+  version = "unstable-2023-03-02";
+
+  src = fetchFromGitHub {
+    owner = "letoram";
+    repo = "pipeworld";
+    rev = "9ea79f72ad500fe78b9f46e680be87eaac3bfb0e";
+    hash = "sha256-/cjse6XXrdLoUB35GLgl871qINOm4SvKPTbfoBceLu0=";
+  };
+
+  dontConfigure = true;
+
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p ${placeholder "out"}/share/arcan/appl/
+    cp -a ./pipeworld ${placeholder "out"}/share/arcan/appl/
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/letoram/pipeworld";
+    description = "Dataflow 'spreadsheet' desktop environment";
+    longDescription = ''
+      Pipeworld is a zooming dataflow tool and desktop heavily inspired by
+      userland. It is built using the arcan desktop engine.
+
+      It combines the programmable processing of shell scripts and pipes, the
+      interactive visual addressing/programming model of spread sheets, the
+      scenegraph- and interactive controls-, IPC- and client processing- of
+      display servers into one model with zoomable tiling window management.
+
+      It can be used as a standalone desktop of its own, or as a normal
+      application within another desktop as a 'substitute' for your normal
+      terminal emulator.
+    '';
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ AndersonTorres ];
+    platforms = platforms.all;
+  };
+})
diff --git a/pkgs/desktops/arcan/pipeworld/default.nix b/pkgs/desktops/arcan/pipeworld/default.nix
deleted file mode 100644
index 9474535133fd..000000000000
--- a/pkgs/desktops/arcan/pipeworld/default.nix
+++ /dev/null
@@ -1,50 +0,0 @@
-{ lib
-, stdenvNoCC
-, fetchFromGitHub
-}:
-
-stdenvNoCC.mkDerivation (finalPackages: {
-  pname = "pipeworld";
-  version = "unstable-2023-03-02";
-
-  src = fetchFromGitHub {
-    owner = "letoram";
-    repo = "pipeworld";
-    rev = "9ea79f72ad500fe78b9f46e680be87eaac3bfb0e";
-    hash = "sha256-/cjse6XXrdLoUB35GLgl871qINOm4SvKPTbfoBceLu0=";
-  };
-
-  dontConfigure = true;
-
-  dontBuild = true;
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p ${placeholder "out"}/share/arcan/appl/
-    cp -a ./pipeworld ${placeholder "out"}/share/arcan/appl/
-
-    runHook postInstall
-  '';
-
-  meta = with lib; {
-    homepage = "https://github.com/letoram/pipeworld";
-    description = "Dataflow 'spreadsheet' desktop environment";
-    longDescription = ''
-      Pipeworld is a zooming dataflow tool and desktop heavily inspired by
-      userland. It is built using the arcan desktop engine.
-
-      It combines the programmable processing of shell scripts and pipes, the
-      interactive visual addressing/programming model of spread sheets, the
-      scenegraph- and interactive controls-, IPC- and client processing- of
-      display servers into one model with zoomable tiling window management.
-
-      It can be used as a standalone desktop of its own, or as a normal
-      application within another desktop as a 'substitute' for your normal
-      terminal emulator.
-    '';
-    license = licenses.bsd3;
-    maintainers = with maintainers; [ AndersonTorres ];
-    platforms = platforms.all;
-  };
-})

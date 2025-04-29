From: "Savchenko Dmitriy" <apicalium@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pencil2d: init at 0.7.0
Date: Tue, 29 Apr 2025 20:21:35 +0000
Message-ID: <402895.patch.2ef952daac1c@nixpkgs.nixlore.dev>
In-Reply-To: <402895@nixpkgs.nixlore.dev>
References: <402895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402895/commits/2ef952daac1ca086130c0d747e4df9e57ba2d334
X-GitHub-Login: agvantibo-again
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

QT software for hand-drawn 2d animation

fixes #399803
---
 pkgs/by-name/pe/pencil2d/package.nix | 41 ++++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/pe/pencil2d/package.nix

diff --git a/pkgs/by-name/pe/pencil2d/package.nix b/pkgs/by-name/pe/pencil2d/package.nix
new file mode 100644
index 000000000000..1cf6310b36dd
--- /dev/null
+++ b/pkgs/by-name/pe/pencil2d/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  qt5,
+}:
+
+stdenv.mkDerivation (FinalAttrs: {
+  pname = "pencil2d";
+  version = "0.7.0";
+
+  src = fetchFromGitHub {
+    owner = "pencil2d";
+    repo = "pencil";
+    tag = "v${FinalAttrs.version}";
+    hash = "sha256-OuZpKgX2BgfuQdnjk/RTBww/blO1CIrYWr7KytqcIbQ=";
+  };
+
+  nativeBuildInputs = with qt5; [
+    qmake
+    wrapQtAppsHook
+    qttools
+  ];
+
+  buildInputs = with qt5; [
+    qtbase
+    qtmultimedia
+    qtsvg
+    qtwayland
+  ];
+
+  meta = {
+    description = "An easy, intuitive tool to make 2D hand-drawn animations";
+    homepage = "https://www.pencil2d.org/";
+    downloadPage = "https://github.com/pencil2d/pencil";
+    license = lib.licenses.gpl2;
+    maintainers = with lib.maintainers; [ agvantibo ];
+    platforms = lib.platforms.linux;
+    mainProgram = "pencil2d";
+  };
+})

From: "Savchenko Dmitriy" <apicalium@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pencil2d: init at 0.7.0 (#402895)
Date: Fri, 23 May 2025 13:00:36 +0000
Message-ID: <410154.patch.40986e70940b@nixpkgs.nixlore.dev>
In-Reply-To: <410154@nixpkgs.nixlore.dev>
References: <410154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410154/commits/40986e70940bc46f4f875e5954d5e6feb6e4a08a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e2cbbf11fcfc5dc6c7625c5f10f31913dd3003ac)
---
 pkgs/by-name/pe/pencil2d/package.nix | 41 ++++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/pe/pencil2d/package.nix

diff --git a/pkgs/by-name/pe/pencil2d/package.nix b/pkgs/by-name/pe/pencil2d/package.nix
new file mode 100644
index 000000000000..0cb6cbd4a433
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
+    description = "Easy, intuitive tool to make 2D hand-drawn animations";
+    homepage = "https://www.pencil2d.org/";
+    downloadPage = "https://github.com/pencil2d/pencil";
+    license = lib.licenses.gpl2;
+    maintainers = with lib.maintainers; [ agvantibo ];
+    platforms = lib.platforms.linux;
+    mainProgram = "pencil2d";
+  };
+})

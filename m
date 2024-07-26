From: "Malzoro" <bitbunny@skiff.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] shellstorm-qt new package
Date: Fri, 26 Jul 2024 08:49:24 +0000
Message-ID: <330121.patch.d417a385477d@nixpkgs.nixlore.dev>
In-Reply-To: <330121@nixpkgs.nixlore.dev>
References: <330121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330121/commits/d417a385477d45a8b34ee7131b64cd7f76d569ad
X-GitHub-Login: algoatson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/shellstorm-qt/default.nix | 48 +++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/tools/security/shellstorm-qt/default.nix

diff --git a/pkgs/tools/security/shellstorm-qt/default.nix b/pkgs/tools/security/shellstorm-qt/default.nix
new file mode 100644
index 000000000000..b8b9d3d52f41
--- /dev/null
+++ b/pkgs/tools/security/shellstorm-qt/default.nix
@@ -0,0 +1,48 @@
+{ pkgs ? import <nixpkgs> {}
+, stdenv ? pkgs.stdenv
+, qtbase ? pkgs.qt6.qtbase
+, full ? pkgs.qt6.full
+, cmake ? pkgs.cmake
+, wrapQtAppsHook ? pkgs.qt6.wrapQtAppsHook
+, fetchFromGitHub ? pkgs.fetchFromGitHub
+}:
+
+stdenv.mkDerivation {
+  pname = "shellstorm-qt";
+  version = "1.0";
+
+  src = fetchFromGitHub {
+    owner = "algoatson";
+    repo = "shellstorm-qt";
+    rev = "c4eb37395e28fe25dd7312c9414d85a160e46457"; # or another commit, tag, or branch
+    sha256 = "sha256-KbdqGVqOz8CLPBOGiC5qsOpLW4Rzoalnsl0l55afJ7s";
+  };
+
+  buildInputs = [
+    qtbase
+    full
+  ];
+
+  # cmakeFlags = [
+  #   "-DCMAKE_BUILD_TYPE=Release"
+  #
+  # ];
+  configurePhase = ''
+    cd src
+    cmake .
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    wrapQtAppsHook
+  ];
+
+  buildPhase = ''
+    cmake --build . --config Release
+  '';
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp ./shellstorm-qt $out/bin/
+  '';
+}

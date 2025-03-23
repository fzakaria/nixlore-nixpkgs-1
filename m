From: "yeoldegrove" <git@yeoldegrove.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] kleiner-brauhelfer-2: init at 2.6.2-unstable-2024-12-08
Date: Sun, 23 Mar 2025 16:14:41 +0000
Message-ID: <392432.patch.d8505aac4d27@nixpkgs.nixlore.dev>
In-Reply-To: <392432@nixpkgs.nixlore.dev>
References: <392432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392432/commits/d8505aac4d270ae7bbe691d0dced0c2ab4410216
X-GitHub-Login: yeoldegrove
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../kl/kleiner-brauhelfer-2/package.nix       | 83 +++++++++++++++++++
 1 file changed, 83 insertions(+)
 create mode 100644 pkgs/by-name/kl/kleiner-brauhelfer-2/package.nix

diff --git a/pkgs/by-name/kl/kleiner-brauhelfer-2/package.nix b/pkgs/by-name/kl/kleiner-brauhelfer-2/package.nix
new file mode 100644
index 000000000000..bef150af61f8
--- /dev/null
+++ b/pkgs/by-name/kl/kleiner-brauhelfer-2/package.nix
@@ -0,0 +1,83 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  qt6,
+  makeDesktopItem,
+  copyDesktopItems,
+}:
+
+let
+  inherit (qt6)
+    qmake
+    qtbase
+    qtwebengine
+    qtwebchannel
+    qtpositioning
+    qtsvg
+    wrapQtAppsHook
+    ;
+in
+stdenv.mkDerivation rec {
+  pname = "kleiner-brauhelfer-2";
+  version = "2.6.2-unstable-2024-12-08";
+
+  src = fetchFromGitHub {
+    owner = "kleiner-brauhelfer";
+    repo = "kleiner-brauhelfer-2";
+    rev = "9302975bc9af170134be6918c60d9566b6ed18a9";
+    hash = "sha256-gP046NWc/LRLvZBxEH1wTsSe8z5KDYaBZI2B5+TgeGw=";
+  };
+
+  nativeBuildInputs = [
+    qmake
+    wrapQtAppsHook
+    copyDesktopItems
+  ];
+
+  buildInputs = [
+    qtbase
+    qtwebengine
+    qtwebchannel
+    qtpositioning
+    qtsvg
+  ];
+
+  qmakeFlags = [
+    "CONFIG+=release"
+    "kleiner-brauhelfer-2.pro"
+  ];
+
+  # upstream desktop file is only German
+  desktopItems = [
+    (makeDesktopItem {
+      name = "kleiner-brauhelfer-2";
+      exec = "kleiner-brauhelfer-2";
+      icon = "kleiner-brauhelfer-2";
+      desktopName = "Kleiner Brauhelfer 2";
+      genericName = "Brewing Software";
+      comment = "Brewing software for home brewers to create and manage beer batches";
+      categories = [ "Utility" ];
+    })
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/{bin,share/icons}
+    install -Dm755 bin/kleiner-brauhelfer-2 $out/bin/kleiner-brauhelfer-2
+    install -Dm644 kleiner-brauhelfer/images/logo.svg $out/share/icons/kleiner-brauhelfer-2.svg
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Brewing software for home brewers to create and manage beer batches";
+    homepage = "https://kleiner-brauhelfer.de";
+    changelog = "https://github.com/kleiner-brauhelfer/kleiner-brauhelfer-2/blob/${src.rev}/CHANGELOG.md";
+    license = lib.licenses.gpl3Plus;
+    mainProgram = "kleiner-brauhelfer-2";
+    maintainers = with lib.maintainers; [ yeoldegrove ];
+    platforms = lib.platforms.linux;
+  };
+}

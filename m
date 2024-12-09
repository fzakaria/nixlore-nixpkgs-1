From: "Leah Amelia Chen" <hi@pluie.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] powertabeditor: init at 2.0.21
Date: Mon, 09 Dec 2024 15:24:36 +0000
Message-ID: <363611.patch.030b96073cc9@nixpkgs.nixlore.dev>
In-Reply-To: <363611@nixpkgs.nixlore.dev>
References: <363611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363611/commits/030b96073cc9c86fa4567818de564348aeb6068d
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/powertabeditor/package.nix | 60 ++++++++++++++++++++++
 1 file changed, 60 insertions(+)
 create mode 100644 pkgs/by-name/po/powertabeditor/package.nix

diff --git a/pkgs/by-name/po/powertabeditor/package.nix b/pkgs/by-name/po/powertabeditor/package.nix
new file mode 100644
index 000000000000..3e28bcf0a954
--- /dev/null
+++ b/pkgs/by-name/po/powertabeditor/package.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+
+  cmake,
+  ninja,
+  pkg-config,
+  doctest,
+
+  boost,
+  qt6,
+  nlohmann_json,
+  rtmidi,
+  pugixml,
+  minizip,
+
+  nix-update-script,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "powertabeditor";
+  version = "2.0.21";
+
+  src = fetchFromGitHub {
+    owner = "powertab";
+    repo = "powertabeditor";
+    tag = finalAttrs.version;
+    hash = "sha256-mYFguVcF7Xb6rXIIMXAUzRYddlvQDRj7zu6on7GGGeA=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    pkg-config
+    doctest
+    qt6.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    boost
+    qt6.qtbase
+    qt6.qttools
+    nlohmann_json
+    rtmidi
+    pugixml
+    minizip
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "View and edit guitar tablature";
+    homepage = "https://powertab.github.io/";
+    changelog = "https://github.com/powertab/powertabeditor/blob/refs/tags/${finalAttrs.version}/CHANGELOG.md";
+    license = with lib.licenses; [ gpl3Plus ];
+    platforms = with lib.platforms; linux ++ darwin ++ windows;
+    maintainers = with lib.maintainers; [ pluiedev ];
+    mainProgram = "powertabeditor";
+  };
+})

From: "Rafael Mazzutti" <rafaelmazz22@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crystal-dock: init at 2.2
Date: Sun, 04 Aug 2024 00:52:47 +0000
Message-ID: <332121.patch.613cb4e8a553@nixpkgs.nixlore.dev>
In-Reply-To: <332121@nixpkgs.nixlore.dev>
References: <332121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332121/commits/613cb4e8a5536dc0234d99c01dbd96c84a2e70b2
X-GitHub-Login: rafameou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/crystal-dock/package.nix | 42 ++++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/cr/crystal-dock/package.nix

diff --git a/pkgs/by-name/cr/crystal-dock/package.nix b/pkgs/by-name/cr/crystal-dock/package.nix
new file mode 100644
index 000000000000..e0b3be7ae7fc
--- /dev/null
+++ b/pkgs/by-name/cr/crystal-dock/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  kdePackages,
+  qt6,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "crystal-dock";
+  version = "2.2";
+
+  src = fetchFromGitHub {
+    owner = "dangvd";
+    repo = "crystal-dock";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-c5Kae2cZ/DoJ972VT4kQWNUr2cF6Noy3nPIChWok/BA=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    kdePackages.extra-cmake-modules
+    qt6.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    kdePackages.layer-shell-qt
+    qt6.qtbase
+    qt6.qtwayland
+  ];
+
+  cmakeDir = "../src";
+
+  meta = with lib; {
+    description = "Dock (desktop panel) for Linux desktop";
+    mainProgram = "crystal-dock";
+    license = licenses.gpl3Only;
+    homepage = "https://github.com/dangvd/crystal-dock";
+    maintainers = with maintainers; [ rafameou ];
+    platforms = platforms.linux;
+  };
+})

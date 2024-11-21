From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] karp: init at 0-unstable-2024-11-20
Date: Thu, 21 Nov 2024 07:06:08 +0000
Message-ID: <357773.patch.94c04ecddbb4@nixpkgs.nixlore.dev>
In-Reply-To: <357773@nixpkgs.nixlore.dev>
References: <357773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357773/commits/94c04ecddbb4c0fa19d43805e57f1ed8e3eea7a7
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/karp/package.nix | 71 ++++++++++++++++++++++++++++++++
 1 file changed, 71 insertions(+)
 create mode 100644 pkgs/by-name/ka/karp/package.nix

diff --git a/pkgs/by-name/ka/karp/package.nix b/pkgs/by-name/ka/karp/package.nix
new file mode 100644
index 000000000000..0ff3390dd3ea
--- /dev/null
+++ b/pkgs/by-name/ka/karp/package.nix
@@ -0,0 +1,71 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitLab,
+  cmake,
+  qt6,
+  kdePackages,
+  ghostscript,
+  qpdf,
+  ninja,
+}:
+
+stdenv.mkDerivation {
+  pname = "karp";
+  version = "0-unstable-2024-11-20";
+
+  src = fetchFromGitLab {
+    domain = "invent.kde.org";
+    owner = "graphics";
+    repo = "karp";
+    rev = "f26d6c43adc2feb2b0569df126f3a7be5d95ac2e";
+    hash = "sha256-w1wrPaqQ6NBtbY5OEtxGlc72mXuLrlefq6A02U9wWHc=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    qt6.wrapQtAppsHook
+    kdePackages.extra-cmake-modules
+  ];
+
+  qtWrapperArgs = [
+    "--prefix PATH : ${
+      lib.makeBinPath [
+        qpdf
+        ghostscript
+      ]
+    }"
+  ];
+
+  buildInputs = [
+    qt6.qtbase
+    kdePackages.kirigami
+    kdePackages.kirigami-addons
+    kdePackages.kcoreaddons
+    kdePackages.kconfig
+    kdePackages.ki18n
+    qt6.qtdeclarative
+    qt6.qtwayland
+    qt6.qtsvg
+    qt6.qtwebengine
+  ];
+
+  meta = {
+    homepage = "https://apps.kde.org/karp/";
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ bot-wxt1221 ];
+    description = "KDE alternative to PDF arranger";
+    license = with lib.licenses; [
+      bsd3
+      cc-by-sa-40
+      cc0
+      # FSFAP
+      gpl2Only
+      gpl3Only
+      lgpl2Plus
+      # https://invent.kde.org/graphics/karp/-/blob/master/LICENSES/LicenseRef-KDE-Accepted-GPL.txt
+    ];
+    mainProgram = "karp";
+  };
+}

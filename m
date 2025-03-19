From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 006/100] qdocumentview: init at 0.3.0
Date: Wed, 19 Mar 2025 18:12:28 +0000
Message-ID: <391343.patch.f330cb98547d@nixpkgs.nixlore.dev>
In-Reply-To: <391343@nixpkgs.nixlore.dev>
References: <391343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391343/commits/f330cb98547db70feaa919246613d0836f3db3be
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qd/qdocumentview/package.nix | 45 +++++++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/qd/qdocumentview/package.nix

diff --git a/pkgs/by-name/qd/qdocumentview/package.nix b/pkgs/by-name/qd/qdocumentview/package.nix
new file mode 100644
index 000000000000..ff6c6934942a
--- /dev/null
+++ b/pkgs/by-name/qd/qdocumentview/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  kdePackages,
+  meson,
+  ninja,
+  pkg-config,
+  cmake,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "qdocumentview";
+  version = "0.3.0";
+
+  src = fetchFromGitLab {
+    owner = "extraqt";
+    repo = "qdocumentview";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-fGm19Bl3lSvMhau2jByZTTThwfWnsrm/Xx82J6ZJcVo=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    cmake
+    pkg-config
+  ];
+
+  buildInputs = [
+    kdePackages.qtbase
+    kdePackages.poppler
+  ];
+
+  dontWrapQtApps = true;
+
+  meta = {
+    description = "Widget to render multi-page documents";
+    mainProgram = "qdocumentview";
+    homepage = "https://gitlab.com/extraqt/qdocumentview";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ emaryn ];
+    platforms = lib.platforms.linux;
+  };
+})

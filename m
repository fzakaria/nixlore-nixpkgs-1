From: "Heitor Augusto" <IAm.HeitorALN@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plasma-panel-spacer-extended: init at 1.9.0
Date: Sat, 07 Dec 2024 13:34:54 +0000
Message-ID: <362817.patch.d2fd5599207d@nixpkgs.nixlore.dev>
In-Reply-To: <362817@nixpkgs.nixlore.dev>
References: <362817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362817/commits/d2fd5599207dd6835000701011b3d4cb5d3a8eda
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7578f3833bf6f4bfac41449444885ccd952345c0)
---
 .../plasma-panel-spacer-extended/package.nix  | 50 +++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 pkgs/by-name/pl/plasma-panel-spacer-extended/package.nix

diff --git a/pkgs/by-name/pl/plasma-panel-spacer-extended/package.nix b/pkgs/by-name/pl/plasma-panel-spacer-extended/package.nix
new file mode 100644
index 000000000000..b6877859a793
--- /dev/null
+++ b/pkgs/by-name/pl/plasma-panel-spacer-extended/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  kdePackages,
+  glib,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "plasma-panel-spacer-extended";
+  version = "1.9.0";
+
+  src = fetchFromGitHub {
+    owner = "luisbocanegra";
+    repo = "plasma-panel-spacer-extended";
+    rev = "refs/tags/v${finalAttrs.version}";
+    hash = "sha256-3ediynClboG6/dBQTih6jJPGjsTBZhZKOPQAjGLRNmk=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    kdePackages.extra-cmake-modules
+  ];
+
+  buildInputs = [
+    kdePackages.kdeplasma-addons
+    kdePackages.plasma-desktop
+  ];
+
+  strictDeps = true;
+
+  cmakeFlags = [ (lib.cmakeFeature "Qt6_DIR" "${kdePackages.qtbase}/lib/cmake/Qt6") ];
+
+  propagatedUserEnvPkgs = [ glib ];
+
+  dontWrapQtApps = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Spacer with mouse gestures for the KDE Plasma Panel";
+    homepage = "https://github.com/luisbocanegra/plasma-panel-spacer-extended";
+    changelog = "https://github.com/luisbocanegra/plasma-panel-spacer-extended/blob/main/CHANGELOG.md";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ HeitorAugustoLN ];
+    inherit (kdePackages.kwindowsystem.meta) platforms;
+  };
+})

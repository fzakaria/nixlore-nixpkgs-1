From: "FKouhai" <frandres00@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opencloud-desktop: init at 1.0.0
Date: Thu, 24 Apr 2025 23:41:40 +0000
Message-ID: <401584.patch.cfc0080deeeb@nixpkgs.nixlore.dev>
In-Reply-To: <401584@nixpkgs.nixlore.dev>
References: <401584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401584/commits/cfc0080deeeb1d8b7bf8a5accd5354654796ac0c
X-GitHub-Login: FKouhai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opencloud-desktop/package.nix | 54 +++++++++++++++++++
 1 file changed, 54 insertions(+)
 create mode 100644 pkgs/by-name/op/opencloud-desktop/package.nix

diff --git a/pkgs/by-name/op/opencloud-desktop/package.nix b/pkgs/by-name/op/opencloud-desktop/package.nix
new file mode 100644
index 000000000000..75603c122918
--- /dev/null
+++ b/pkgs/by-name/op/opencloud-desktop/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  cmake,
+  kdePackages,
+  fetchFromGitHub,
+  libre-graph-api-cpp-qt-client,
+  kdsingleapplication,
+  nix-update-script,
+  qt6,
+  versionCheckHook,
+  stdenv,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "opencloud-desktop";
+  version = "1.0.0";
+  src = fetchFromGitHub {
+    owner = "opencloud-eu";
+    repo = "desktop";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-sGbjFPidPncCu9LqaeClrXoKQUzhbR1XbX8RoLuz+N8=";
+  };
+
+  buildInputs = [
+    kdePackages.extra-cmake-modules
+    qt6.qtbase
+    qt6.qtdeclarative
+    qt6.qttools
+    kdePackages.qtkeychain
+    libre-graph-api-cpp-qt-client
+    kdsingleapplication
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    qt6.wrapQtAppsHook
+  ];
+
+  strictDeps = true;
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgram = "${placeholder "out"}/bin/opencloudcmd";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    changelog = "https://github.com/opencloud-eu/desktop/releases/tag/v${finalAttrs.version}";
+    description = "Desktop Application for OpenCloud";
+    downloadPage = "https://github.com/opencloud-eu/desktop";
+    homepage = "https://opencloud.eu/en";
+    license = lib.licenses.gpl2Only;
+    maintainers = [ lib.maintainers.FKouhai ];
+  };
+})

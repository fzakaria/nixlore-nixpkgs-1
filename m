From: "Tom van Dijk" <18gatenmaker6@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] slint-viewer: init at 1.10.0
Date: Mon, 31 Mar 2025 15:13:11 +0000
Message-ID: <394944.patch.dc2a52164dc5@nixpkgs.nixlore.dev>
In-Reply-To: <394944@nixpkgs.nixlore.dev>
References: <394944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394944/commits/dc2a52164dc56e82136fb202ad9417a13151234d
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: awwpotato <153149335+awwpotato@users.noreply.github.com>
---
 pkgs/by-name/sl/slint-viewer/package.nix | 52 ++++++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/sl/slint-viewer/package.nix

diff --git a/pkgs/by-name/sl/slint-viewer/package.nix b/pkgs/by-name/sl/slint-viewer/package.nix
new file mode 100644
index 000000000000..09b252ec294c
--- /dev/null
+++ b/pkgs/by-name/sl/slint-viewer/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  rustPlatform,
+  fetchCrate,
+  kdePackages,
+  libGL,
+  nix-update-script,
+  versionCheckHook,
+  withQt6Support ? true,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "slint-viewer";
+  version = "1.10.0";
+
+  src = fetchCrate {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-i6JB/bc8lQE9K9Jy1mUz2I/LKIoEtc/dgJzsQTcEXeQ=";
+  };
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-fXREHHPR2CZtyvvOdL5wKnkmT1q9Xj+ik2lR/52ApLI=";
+
+  CXXFLAGS = lib.optionals withQt6Support [
+    "-I ${lib.getDev libGL}/include"
+  ];
+
+  nativeBuildInputs = lib.optionals withQt6Support (
+    with kdePackages;
+    [
+      qtbase
+      qtsvg
+      wrapQtAppsHook
+    ]
+  );
+
+  # There are no tests
+  doCheck = false;
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Viewer for .slint files from the Slint Project";
+    mainProgram = "slint-viewer";
+    homepage = "https://github.com/slint-ui/slint/tree/master/tools/viewer";
+    license = lib.licenses.gpl3Only;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    maintainers = with lib.maintainers; [ dtomvan ];
+  };
+})

From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] oo7-server: init at 0.4.0
Date: Thu, 06 Mar 2025 17:36:00 +0000
Message-ID: <387661.patch.88fecd6d94e9@nixpkgs.nixlore.dev>
In-Reply-To: <387661@nixpkgs.nixlore.dev>
References: <387661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387661/commits/88fecd6d94e9e54d20db0912a56c7f1914723fc5
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
(cherry picked from commit 3244bcff7ac7501a25b5b39490b608f3e3fa9dd6)
---
 pkgs/by-name/oo/oo7-server/package.nix | 42 ++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/oo/oo7-server/package.nix

diff --git a/pkgs/by-name/oo/oo7-server/package.nix b/pkgs/by-name/oo/oo7-server/package.nix
new file mode 100644
index 000000000000..4c5cae927acd
--- /dev/null
+++ b/pkgs/by-name/oo/oo7-server/package.nix
@@ -0,0 +1,42 @@
+{
+  cargo,
+  meson,
+  ninja,
+  oo7,
+  pkg-config,
+  rustPlatform,
+  rustc,
+  stdenv,
+  systemdLibs,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "oo7-server";
+  inherit (oo7) version src cargoDeps;
+
+  sourceRoot = "${finalAttrs.src.name}/server";
+  cargoRoot = "../";
+
+  nativeBuildInputs = [
+    pkg-config
+    meson
+    ninja
+    rustPlatform.cargoSetupHook
+    rustc
+    cargo
+  ];
+
+  buildInputs = [
+    systemdLibs
+  ];
+
+  meta = {
+    inherit (oo7.meta)
+      homepage
+      changelog
+      license
+      maintainers
+      platforms
+      ;
+    description = "${oo7.meta.description} (Daemon)";
+  };
+})

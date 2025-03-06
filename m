From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] oo7-portal: init at 0.4.0
Date: Thu, 06 Mar 2025 17:35:59 +0000
Message-ID: <387661.patch.61815445acbc@nixpkgs.nixlore.dev>
In-Reply-To: <387661@nixpkgs.nixlore.dev>
References: <387661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387661/commits/61815445acbcbad26f1c7965753d5abe1eab5604
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
(cherry picked from commit 6fee7756bd0ae3c96a723392fdf4c5ecba50bad2)
---
 pkgs/by-name/oo/oo7-portal/package.nix | 42 ++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/oo/oo7-portal/package.nix

diff --git a/pkgs/by-name/oo/oo7-portal/package.nix b/pkgs/by-name/oo/oo7-portal/package.nix
new file mode 100644
index 000000000000..2622e3f9f382
--- /dev/null
+++ b/pkgs/by-name/oo/oo7-portal/package.nix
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
+  pname = "oo7-portal";
+  inherit (oo7) version src cargoDeps;
+
+  sourceRoot = "${finalAttrs.src.name}/portal";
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
+    description = "${oo7.meta.description} (XDG Desktop Portal)";
+  };
+})

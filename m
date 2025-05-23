From: "Leah Amelia Chen" <hi@pluie.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] quick-webapps: init at 1.0.2
Date: Fri, 23 May 2025 23:05:47 +0000
Message-ID: <410339.patch.c5a957957209@nixpkgs.nixlore.dev>
In-Reply-To: <410339@nixpkgs.nixlore.dev>
References: <410339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410339/commits/c5a957957209105c6b2ad41b90474ee50dd128d2
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #312216
Succeeds #322226

(cherry picked from commit 049f62637b4a4f662e282c17390f32e4681aa0a5)
---
 pkgs/by-name/qu/quick-webapps/package.nix | 67 +++++++++++++++++++++++
 1 file changed, 67 insertions(+)
 create mode 100644 pkgs/by-name/qu/quick-webapps/package.nix

diff --git a/pkgs/by-name/qu/quick-webapps/package.nix b/pkgs/by-name/qu/quick-webapps/package.nix
new file mode 100644
index 000000000000..aadb689f944a
--- /dev/null
+++ b/pkgs/by-name/qu/quick-webapps/package.nix
@@ -0,0 +1,67 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+
+  just,
+  pkg-config,
+  makeBinaryWrapper,
+  libcosmicAppHook,
+
+  libxkbcommon,
+  openssl,
+  wayland,
+
+  nix-update-script,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "quick-webapps";
+  version = "1.0.2";
+
+  src = fetchFromGitHub {
+    owner = "cosmic-utils";
+    repo = "web-apps";
+    tag = finalAttrs.version;
+    hash = "sha256-yd4lALm7eG4NxrvaduZC1SZEE83j/nRsG2ufrfUMJJM=";
+  };
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-gg8WCzKbpFT8SRzMxC7ezvv+uN9IpIbGy/yytFC9uaM=";
+
+  nativeBuildInputs = [
+    just
+    pkg-config
+    libcosmicAppHook
+  ];
+
+  buildInputs = [
+    libxkbcommon
+    openssl
+  ];
+
+  env.VERGEN_GIT_SHA = finalAttrs.src.tag;
+
+  dontUseJustBuild = true;
+  dontUseJustCheck = true;
+
+  justFlags = [
+    "--set"
+    "prefix"
+    (placeholder "out")
+    "--set"
+    "bin-src"
+    "target/${stdenv.hostPlatform.rust.cargoShortTarget}/release/quick-webapps"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Web App Manager for the COSMIC desktop";
+    homepage = "https://github.com/cosmic-utils/web-apps";
+    license = lib.licenses.gpl3Only;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ pluiedev ];
+    mainProgram = "quick-webapps";
+  };
+})

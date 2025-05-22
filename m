From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iconic: init at 2025.3.2
Date: Thu, 22 May 2025 12:58:21 +0000
Message-ID: <409756.patch.f0fe68a3c525@nixpkgs.nixlore.dev>
In-Reply-To: <409756@nixpkgs.nixlore.dev>
References: <409756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409756/commits/f0fe68a3c525815a398483d3407660b64a70cdad
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ic/iconic/package.nix | 75 ++++++++++++++++++++++++++++++
 1 file changed, 75 insertions(+)
 create mode 100644 pkgs/by-name/ic/iconic/package.nix

diff --git a/pkgs/by-name/ic/iconic/package.nix b/pkgs/by-name/ic/iconic/package.nix
new file mode 100644
index 000000000000..9a7ee856cce2
--- /dev/null
+++ b/pkgs/by-name/ic/iconic/package.nix
@@ -0,0 +1,75 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  meson,
+  ninja,
+  blueprint-compiler,
+  wrapGAppsHook4,
+  desktop-file-utils,
+  rustPlatform,
+  cargo,
+  rustc,
+  pkg-config,
+  glib,
+  libadwaita,
+  libxml2,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "iconic";
+  version = "2025.3.2";
+
+  src = fetchFromGitHub {
+    owner = "youpie";
+    repo = "Iconic";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-mj95GShV/PxFXweL14zTVANO10CGpXyktJjJGtD1XS8=";
+  };
+
+  postPatch = ''
+    substituteInPlace src/windows/file_handling.rs \
+      --replace-fail "/app" "$out"
+    substituteInPlace src/windows/regeneration.rs \
+      --replace-fail "/app" "$out"
+    substituteInPlace src/config.rs \
+      --replace-fail "/app" "$out"
+    substituteInPlace src/window.rs \
+      --replace-fail "create_dir" "create_dir_all"
+  '';
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs) pname version src;
+    hash = "sha256-/D4l85PO2h+172f8AgQFze665otIeouxEdVL56f+hoM=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    blueprint-compiler
+    wrapGAppsHook4
+    rustPlatform.cargoSetupHook
+    cargo
+    rustc
+    desktop-file-utils
+    pkg-config
+  ];
+
+  buildInputs = [
+    glib
+    libadwaita
+    libxml2
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    homepage = "https://github.com/youpie/Iconic";
+    description = "Easilly add images on top of folders";
+    mainProgram = "folder_icon";
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ emaryn ];
+  };
+})

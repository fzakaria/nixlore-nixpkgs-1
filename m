From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jogger: init at 1.2.4-unstable-2024-04-05
Date: Tue, 10 Sep 2024 07:08:53 +0000
Message-ID: <340942.patch.6665ee1b5031@nixpkgs.nixlore.dev>
In-Reply-To: <340942@nixpkgs.nixlore.dev>
References: <340942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340942/commits/6665ee1b5031e2568266300ae28f86d60c4877f9
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jo/jogger/package.nix | 72 ++++++++++++++++++++++++++++++
 1 file changed, 72 insertions(+)
 create mode 100644 pkgs/by-name/jo/jogger/package.nix

diff --git a/pkgs/by-name/jo/jogger/package.nix b/pkgs/by-name/jo/jogger/package.nix
new file mode 100644
index 000000000000..465e5478ff2c
--- /dev/null
+++ b/pkgs/by-name/jo/jogger/package.nix
@@ -0,0 +1,72 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitea,
+  rustPlatform,
+  meson,
+  ninja,
+  pkg-config,
+  cargo,
+  rustc,
+  blueprint-compiler,
+  wrapGAppsHook4,
+  desktop-file-utils,
+  libadwaita,
+  libshumate,
+  alsa-lib,
+  espeak,
+  sqlite,
+  glib-networking,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "jogger";
+  version = "1.2.4-unstable-2024-04-05";
+
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "baarkerlounger";
+    repo = "jogger";
+    rev = "09386b9503a9b996b86ea4638268403868b24d6a";
+    hash = "sha256-oGjqYRHkYk22/RzDc5c0066SlOPGRGC6z/BTn1DM03o=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoTarball {
+    inherit (finalAttrs) pname version src;
+    hash = "sha256-+8mMJgLHLUdFLOwjhXolHcVUP+s/j6PlWeRh8sGRYTc=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    rustPlatform.cargoSetupHook
+    rustPlatform.bindgenHook
+    cargo
+    rustc
+    blueprint-compiler
+    wrapGAppsHook4
+    desktop-file-utils
+  ];
+
+  buildInputs = [
+    libadwaita
+    libshumate
+    alsa-lib
+    espeak
+    sqlite
+    glib-networking
+  ];
+
+  meta = {
+    description = "App for Gnome Mobile to Track running and other workouts";
+    homepage = "https://codeberg.org/baarkerlounger/jogger";
+    license = with lib.licenses; [
+      gpl3Plus
+      cc0
+    ];
+    mainProgram = "jogger";
+    maintainers = with lib.maintainers; [ aleksana ];
+    platforms = lib.platforms.linux;
+  };
+})

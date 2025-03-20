From: "arthsmn" <arthsmn@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 004/100] extension-manager: remove
Date: Thu, 20 Mar 2025 15:24:52 +0000
Message-ID: <391588.patch.1900432a22ff@nixpkgs.nixlore.dev>
In-Reply-To: <391588@nixpkgs.nixlore.dev>
References: <391588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391588/commits/1900432a22ff17e1849e559721f7beed8beb3165
X-GitHub-Login: andrew-field
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/extension-manager/package.nix | 64 -------------------
 1 file changed, 64 deletions(-)
 delete mode 100644 pkgs/by-name/ex/extension-manager/package.nix

diff --git a/pkgs/by-name/ex/extension-manager/package.nix b/pkgs/by-name/ex/extension-manager/package.nix
deleted file mode 100644
index 405dbd32d725..000000000000
--- a/pkgs/by-name/ex/extension-manager/package.nix
+++ /dev/null
@@ -1,64 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  appstream,
-  blueprint-compiler,
-  desktop-file-utils,
-  meson,
-  ninja,
-  pkg-config,
-  wrapGAppsHook4,
-  gettext,
-  gtk4,
-  json-glib,
-  libadwaita,
-  libbacktrace,
-  libsoup_3,
-  libxml2,
-  nix-update-script,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "extension-manager";
-  version = "0.6.1";
-
-  src = fetchFromGitHub {
-    owner = "mjakeman";
-    repo = "extension-manager";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-0AK7wU04gQCS/3FvoAwAEmaP/jC23EduOSRncLjt4l8=";
-  };
-
-  nativeBuildInputs = [
-    appstream
-    blueprint-compiler
-    desktop-file-utils
-    meson
-    ninja
-    pkg-config
-    wrapGAppsHook4
-  ];
-
-  buildInputs = [
-    gettext
-    gtk4
-    json-glib
-    libadwaita
-    libbacktrace
-    libsoup_3
-    libxml2
-  ];
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = {
-    description = "Utility for browsing and installing GNOME Shell Extensions";
-    homepage = "https://github.com/mjakeman/extension-manager";
-    changelog = "https://github.com/mjakeman/extension-manager/releases/tag/v${finalAttrs.version}";
-    license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ arthsmn ];
-    mainProgram = "extension-manager";
-    platforms = lib.platforms.linux;
-  };
-})

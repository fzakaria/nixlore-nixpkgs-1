From: "Leah Amelia Chen" <hi@pluie.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mangojuice: init at 0.7.8 (#354321)
Date: Mon, 09 Dec 2024 18:50:43 +0000
Message-ID: <363683.patch.820f95fddfbb@nixpkgs.nixlore.dev>
In-Reply-To: <363683@nixpkgs.nixlore.dev>
References: <363683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363683/commits/820f95fddfbb1ab69429421e43d4d43a4ae8e621
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1331edaea795556bc849e8d0052427f54bdfbb98)
---
 pkgs/by-name/ma/mangojuice/package.nix | 76 ++++++++++++++++++++++++++
 1 file changed, 76 insertions(+)
 create mode 100644 pkgs/by-name/ma/mangojuice/package.nix

diff --git a/pkgs/by-name/ma/mangojuice/package.nix b/pkgs/by-name/ma/mangojuice/package.nix
new file mode 100644
index 000000000000..297e733637f4
--- /dev/null
+++ b/pkgs/by-name/ma/mangojuice/package.nix
@@ -0,0 +1,76 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  meson,
+  ninja,
+  vala,
+  pkg-config,
+  makeBinaryWrapper,
+
+  gtk4,
+  libadwaita,
+  glib,
+  libgee,
+
+  mangohud,
+  mesa-demos,
+  vulkan-tools,
+
+  nix-update-script,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "mangojuice";
+  version = "0.7.8";
+
+  src = fetchFromGitHub {
+    owner = "radiolamp";
+    repo = "mangojuice";
+    rev = "refs/tags/${finalAttrs.version}";
+    hash = "sha256-EWpXikyO7N2NjONqnTx8+9w16Pt5ne7qX67bYirShjc=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    glib # For glib-compile-schemas
+    vala
+    pkg-config
+    makeBinaryWrapper
+  ];
+
+  buildInputs = [
+    gtk4
+    libadwaita
+    glib
+    libgee
+  ];
+
+  strictDeps = true;
+
+  postFixup =
+    let
+      path = lib.makeBinPath [
+        mangohud
+        mesa-demos
+        vulkan-tools
+      ];
+    in
+    ''
+      wrapProgram $out/bin/mangojuice \
+        --prefix PATH : ${path}
+    '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Convenient alternative to GOverlay for setting up MangoHud";
+    homepage = "https://github.com/radiolamp/mangojuice";
+    license = with lib.licenses; [ gpl3Only ];
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [
+      pluiedev
+      getchoo
+    ];
+  };
+})

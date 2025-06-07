From: "Henry-Hiles" <henry@henryhiles.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gradia: init at v1.4.0
Date: Sat, 07 Jun 2025 19:14:20 +0000
Message-ID: <414826.patch.7715d4a90898@nixpkgs.nixlore.dev>
In-Reply-To: <414826@nixpkgs.nixlore.dev>
References: <414826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414826/commits/7715d4a90898185f7071cb1d09dd39714b390336
X-GitHub-Login: Henry-Hiles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/gradia/package.nix | 64 ++++++++++++++++++++++++++++++
 1 file changed, 64 insertions(+)
 create mode 100644 pkgs/by-name/gr/gradia/package.nix

diff --git a/pkgs/by-name/gr/gradia/package.nix b/pkgs/by-name/gr/gradia/package.nix
new file mode 100644
index 000000000000..88c027b14fc5
--- /dev/null
+++ b/pkgs/by-name/gr/gradia/package.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  gtk4,
+  ninja,
+  meson,
+  libportal,
+  libadwaita,
+  wrapGAppsHook4,
+  fetchFromGitHub,
+  python3Packages,
+  nix-update-script,
+  blueprint-compiler,
+  desktop-file-utils,
+  gobject-introspection,
+}:
+python3Packages.buildPythonApplication rec {
+  pname = "gradia";
+  version = "1.4.0";
+  format = "other";
+
+  src = fetchFromGitHub {
+    owner = "AlexanderVanhee";
+    repo = "gradia";
+    tag = "v${version}";
+    hash = "sha256-9iXz4MjgG4VlystZZIKOheK4hYuz6lRXPivy+1K+cYs=";
+  };
+
+  nativeBuildInputs = [
+    gtk4
+    meson
+    ninja
+    wrapGAppsHook4
+    blueprint-compiler
+    desktop-file-utils
+    gobject-introspection
+  ];
+
+  dependencies = with python3Packages; [
+    pillow
+    pycairo
+    pygobject3
+    pygobject-stubs
+  ];
+
+  buildInputs = [
+    libportal
+    libadwaita
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  dontWrapGApps = true;
+  makeWrapperArgs = [ "\${gappsWrapperArgs[@]}" ];
+
+  meta = {
+    changelog = "https://github.com/AlexanderVanhee/Gradia/releases/tag/${version}";
+    description = "Make your screenshots ready for the world";
+    homepage = "https://github.com/AlexanderVanhee/Gradia";
+    license = lib.licenses.gpl3Only;
+    mainProgram = "gradia";
+    maintainers = with lib.maintainers; [ quadradical ];
+    platforms = lib.platforms.linux;
+  };
+}

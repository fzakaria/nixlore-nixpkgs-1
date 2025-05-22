From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aurea: init at 1.6.1
Date: Thu, 22 May 2025 13:26:26 +0000
Message-ID: <409768.patch.858d5255ee76@nixpkgs.nixlore.dev>
In-Reply-To: <409768@nixpkgs.nixlore.dev>
References: <409768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409768/commits/858d5255ee764ba7bca527f42ec6775fdebeabc0
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/aurea/package.nix | 69 +++++++++++++++++++++++++++++++
 1 file changed, 69 insertions(+)
 create mode 100644 pkgs/by-name/au/aurea/package.nix

diff --git a/pkgs/by-name/au/aurea/package.nix b/pkgs/by-name/au/aurea/package.nix
new file mode 100644
index 000000000000..e901b4d1c466
--- /dev/null
+++ b/pkgs/by-name/au/aurea/package.nix
@@ -0,0 +1,69 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  meson,
+  ninja,
+  blueprint-compiler,
+  desktop-file-utils,
+  pkg-config,
+  wrapGAppsHook4,
+  libsoup_3,
+  glib-networking,
+  libadwaita,
+  nix-update-script,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "aurea";
+  version = "1.6.1";
+  pyproject = false; # uses meson
+
+  src = fetchFromGitHub {
+    owner = "CleoMenezesJr";
+    repo = "Aurea";
+    tag = version;
+    hash = "sha256-XoLqtuh4ZIeKo8xb1ccaK+9K3uGuQfZt9Fb6NeUDCjE=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    blueprint-compiler
+    pkg-config
+    wrapGAppsHook4
+    desktop-file-utils
+  ];
+
+  buildInputs = [
+    libadwaita
+    libsoup_3
+    glib-networking
+  ];
+
+  dependencies = with python3Packages; [
+    pygobject3
+    pillow
+  ];
+
+  strictDeps = true;
+
+  dontWrapGApps = true;
+
+  makeWrapperArgs = [ "\${gappsWrapperArgs[@]}" ];
+
+  postInstallCheck = ''
+    mesonCheckPhase
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Flatpak metainfo banner previewer";
+    homepage = "https://github.com/CleoMenezesJr/Aurea";
+    mainProgram = "aurea";
+    platforms = lib.platforms.linux;
+    license = with lib.licenses; [ gpl3Plus ];
+    maintainers = with lib.maintainers; [ emaryn ];
+  };
+}

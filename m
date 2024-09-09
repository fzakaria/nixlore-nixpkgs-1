From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] monitorets: init at 0.10.1
Date: Mon, 09 Sep 2024 13:00:42 +0000
Message-ID: <340770.patch.7e21e7225521@nixpkgs.nixlore.dev>
In-Reply-To: <340770@nixpkgs.nixlore.dev>
References: <340770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340770/commits/7e21e7225521fda1577c7a136831628f816c50e4
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/monitorets/package.nix | 61 ++++++++++++++++++++++++++
 1 file changed, 61 insertions(+)
 create mode 100644 pkgs/by-name/mo/monitorets/package.nix

diff --git a/pkgs/by-name/mo/monitorets/package.nix b/pkgs/by-name/mo/monitorets/package.nix
new file mode 100644
index 000000000000..4234bbf0904f
--- /dev/null
+++ b/pkgs/by-name/mo/monitorets/package.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  meson,
+  ninja,
+  pkg-config,
+  gobject-introspection,
+  wrapGAppsHook4,
+  desktop-file-utils,
+  libadwaita,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "monitorets";
+  version = "0.10.1";
+  # built with meson, not a python format
+  pyproject = false;
+
+  src = fetchFromGitHub {
+    owner = "jorchube";
+    repo = "monitorets";
+    rev = "refs/tags/${version}";
+    hash = "sha256-Y6cd9Wf2IzHwdxzLUP/U4rervlPUr8s2gKSW8y5I7bg=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    gobject-introspection
+    wrapGAppsHook4
+    desktop-file-utils
+  ];
+
+  buildInputs = [ libadwaita ];
+
+  dependencies = with python3Packages; [
+    pygobject3
+    xdg
+    psutil
+  ];
+
+  dontWrapGApps = true;
+
+  preFixup = ''
+    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
+  '';
+
+  meta = {
+    description = "Simple and quick view at the usage of your computer resources";
+    homepage = "https://github.com/jorchube/monitorets";
+    license = with lib.licenses; [
+      gpl3Plus
+      cc0
+    ];
+    mainProgram = "monitorets";
+    maintainers = with lib.maintainers; [ aleksana ];
+    platforms = lib.platforms.linux;
+  };
+}

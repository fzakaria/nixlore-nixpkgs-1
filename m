From: "awwpotato" <awwpotato@voidq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] teleprompter: init at 1.0.1
Date: Sun, 27 Apr 2025 02:24:27 +0000
Message-ID: <402188.patch.f60dbb6688ee@nixpkgs.nixlore.dev>
In-Reply-To: <402188@nixpkgs.nixlore.dev>
References: <402188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402188/commits/f60dbb6688ee4bd133bfe96a421735361c4c58b5
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/teleprompter/package.nix | 62 ++++++++++++++++++++++++
 1 file changed, 62 insertions(+)
 create mode 100644 pkgs/by-name/te/teleprompter/package.nix

diff --git a/pkgs/by-name/te/teleprompter/package.nix b/pkgs/by-name/te/teleprompter/package.nix
new file mode 100644
index 000000000000..6ca518f821e2
--- /dev/null
+++ b/pkgs/by-name/te/teleprompter/package.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  meson,
+  ninja,
+  pkg-config,
+  wrapGAppsHook4,
+  gettext,
+  glib,
+  desktop-file-utils,
+  appstream-glib,
+  gobject-introspection,
+  libadwaita,
+  nix-update-script,
+}:
+let
+  version = "1.0.1";
+in
+python3Packages.buildPythonApplication {
+  pname = "teleprompter";
+  inherit version;
+  pyproject = false;
+
+  src = fetchFromGitHub {
+    owner = "Nokse22";
+    repo = "teleprompter";
+    tag = "v${version}";
+    hash = "sha256-KnjZJbTM5EH/0aitqCtohE3Xy4ixOsDMthUn8kWjHq8=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    wrapGAppsHook4
+    gettext
+    glib
+    desktop-file-utils
+    appstream-glib
+    gobject-introspection
+  ];
+
+  pythonPath = [ python3Packages.pygobject3 ];
+
+  buildInputs = [ libadwaita ];
+
+  dontWrapGApps = true;
+
+  makeWrapperArgs = [ "\${gappsWrapperArgs[@]}" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Stay on track during speeches";
+    homepage = "https://github.com/Nokse22/teleprompter";
+    changelog = "https://github.com/Nokse22/teleprompter/releases/tag/v${version}";
+    license = lib.licenses.gpl3Plus;
+    mainProgram = "teleprompter";
+    maintainers = [ lib.maintainers.awwpotato ];
+  };
+}

From: "awwpotato" <awwpotato@voidq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] poliedros: init at 1.0.1
Date: Sun, 27 Apr 2025 02:59:19 +0000
Message-ID: <402192.patch.04334ae9f7d3@nixpkgs.nixlore.dev>
In-Reply-To: <402192@nixpkgs.nixlore.dev>
References: <402192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402192/commits/04334ae9f7d36efe2fa888e68306bc67e607c5ff
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/poliedros/package.nix | 60 +++++++++++++++++++++++++++
 1 file changed, 60 insertions(+)
 create mode 100644 pkgs/by-name/po/poliedros/package.nix

diff --git a/pkgs/by-name/po/poliedros/package.nix b/pkgs/by-name/po/poliedros/package.nix
new file mode 100644
index 000000000000..c1d36e41db39
--- /dev/null
+++ b/pkgs/by-name/po/poliedros/package.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  ninja,
+  meson,
+  pkg-config,
+  wrapGAppsHook4,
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
+  pname = "poliedros";
+  inherit version;
+  pyproject = false;
+
+  src = fetchFromGitHub {
+    owner = "kriptolix";
+    repo = "Poliedros";
+    tag = "v${version}";
+    hash = "sha256-1lYEsfyl6ckH1TmMLRP+flnm77INiA8ntnGVWnwpLvs=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    wrapGAppsHook4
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
+    description = "Multi-type dice roller";
+    homepage = "https://github.com/kriptolix/Poliedros";
+    changelog = "https://github.com/kriptolix/Poliedros/releases/tag/v${version}";
+    license = lib.licenses.gpl3Plus;
+    mainProgram = "poliedros";
+    maintainers = [ lib.maintainers.awwpotato ];
+  };
+}

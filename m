From: "jaredmontoya" <49511278+jaredmontoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coulr: init at 2.1.0
Date: Tue, 23 Jul 2024 21:49:17 +0000
Message-ID: <329516.patch.fbfbd547fa40@nixpkgs.nixlore.dev>
In-Reply-To: <329516@nixpkgs.nixlore.dev>
References: <329516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329516/commits/fbfbd547fa40abd4238844e138167b207e819314
X-GitHub-Login: jaredmontoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/coulr/package.nix | 71 +++++++++++++++++++++++++++++++
 1 file changed, 71 insertions(+)
 create mode 100644 pkgs/by-name/co/coulr/package.nix

diff --git a/pkgs/by-name/co/coulr/package.nix b/pkgs/by-name/co/coulr/package.nix
new file mode 100644
index 000000000000..c7db6a671b15
--- /dev/null
+++ b/pkgs/by-name/co/coulr/package.nix
@@ -0,0 +1,71 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3,
+  wrapGAppsHook4,
+  pkg-config,
+  meson,
+  ninja,
+  appstream-glib,
+  desktop-file-utils,
+  gobject-introspection,
+  libadwaita,
+  libportal-gtk4,
+  libnotify,
+  nix-update-script,
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "coulr";
+  version = "2.1.0";
+
+  pyproject = false;
+  dontWrapGApps = true;
+
+  src = fetchFromGitHub {
+    owner = "Huluti";
+    repo = "Coulr";
+    rev = version;
+    hash = "sha256-1xnL5AWl/rLQu3i9m6uxbS4QT+690hmEW8kYTwkg7Gw=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    meson
+    ninja
+    appstream-glib
+    desktop-file-utils
+    gobject-introspection
+    wrapGAppsHook4
+  ];
+
+  buildInputs = [
+    libadwaita
+    libportal-gtk4
+    libnotify
+  ];
+
+  dependencies = [ python3.pkgs.pygobject3 ];
+
+  postPatch = ''
+    patchShebangs build-aux/meson/postinstall.py
+    substituteInPlace build-aux/meson/postinstall.py \
+      --replace-fail gtk-update-icon-cache gtk4-update-icon-cache
+  '';
+
+  preFixup = ''
+    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Color box to help developers and designers";
+    homepage = "https://github.com/Huluti/Coulr";
+    changelog = "https://github.com/Huluti/Coulr/blob/${src.rev}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ jaredmontoya ];
+    mainProgram = "coulr";
+    platforms = lib.platforms.linux;
+  };
+}

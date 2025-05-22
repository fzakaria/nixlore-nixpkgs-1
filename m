From: "thtrf" <r3769.tv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spedread: init at 2.4.7-fixed
Date: Thu, 22 May 2025 11:12:24 +0000
Message-ID: <409720.patch.6298c6279a90@nixpkgs.nixlore.dev>
In-Reply-To: <409720@nixpkgs.nixlore.dev>
References: <409720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409720/commits/6298c6279a90a025712ea8fce57471ac9604fe12
X-GitHub-Login: thtrf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spedread/package.nix | 67 ++++++++++++++++++++++++++++
 1 file changed, 67 insertions(+)
 create mode 100644 pkgs/by-name/sp/spedread/package.nix

diff --git a/pkgs/by-name/sp/spedread/package.nix b/pkgs/by-name/sp/spedread/package.nix
new file mode 100644
index 000000000000..050a2461e252
--- /dev/null
+++ b/pkgs/by-name/sp/spedread/package.nix
@@ -0,0 +1,67 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  meson,
+  ninja,
+  pkg-config,
+  vala,
+  glib,
+  gtk4,
+  libadwaita,
+  wrapGAppsHook4,
+  appstream-glib,
+  desktop-file-utils,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "spedread";
+  version = "2.4.7-fixed";
+
+  src = fetchFromGitHub {
+    owner = "Darazaki";
+    repo = "Spedread";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-wbSayADL2J+GEJWreiyTWtgXjdXC1bloRq1iHRS0VFc=";
+  };
+
+  postPatch = ''
+    substituteInPlace meson.build \
+      --replace-fail "meson.add_install_script('build-aux/meson/postinstall.py')" ""
+  '';
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    vala
+    pkg-config
+    wrapGAppsHook4
+    appstream-glib
+    desktop-file-utils
+  ];
+
+  buildInputs = [
+    glib
+    gtk4
+    libadwaita
+  ];
+
+  postInstall = ''
+    gtk4-update-icon-cache -qtf "$out/share/icons/hicolor"
+    update-desktop-database -q "$out/share/applications"
+    glib-compile-schemas "$out/share/glib-2.0/schemas"
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Rapid word display tool for improved reading focus and reduced eye movement";
+    homepage = "https://github.com/Darazaki/Spedread";
+    changelog = "https://github.com/Darazaki/Spedread/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [ thtrf ];
+    platforms = lib.platforms.linux;
+    mainProgram = "spedread";
+  };
+})

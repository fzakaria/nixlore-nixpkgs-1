From: "aucub" <78630225+aucub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] refine: init at 0.4.0
Date: Mon, 13 Jan 2025 19:17:05 +0000
Message-ID: <373526.patch.19ae64918b4e@nixpkgs.nixlore.dev>
In-Reply-To: <373526@nixpkgs.nixlore.dev>
References: <373526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373526/commits/19ae64918b4e9af6ef6d62707a1ebc991f1796c2
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e93a0ea58aafcc643f2dec761f190cbd86692ca6)
---
 pkgs/by-name/re/refine/package.nix | 103 +++++++++++++++++++++++++++++
 1 file changed, 103 insertions(+)
 create mode 100644 pkgs/by-name/re/refine/package.nix

diff --git a/pkgs/by-name/re/refine/package.nix b/pkgs/by-name/re/refine/package.nix
new file mode 100644
index 000000000000..3edc02195dc3
--- /dev/null
+++ b/pkgs/by-name/re/refine/package.nix
@@ -0,0 +1,103 @@
+{
+  lib,
+  fetchFromGitLab,
+  nix-update-script,
+  blueprint-compiler,
+  desktop-file-utils,
+  libadwaita,
+  meson,
+  ninja,
+  pkg-config,
+  wrapGAppsHook4,
+  python3,
+  libxml2,
+  python3Packages,
+  libportal,
+  libportal-gtk4,
+  appstream,
+  gtk4,
+  glib,
+}:
+
+let
+  libadwaita' = libadwaita.overrideAttrs (oldAttrs: {
+    version = "1.6.2-unstable-2025-01-02";
+    src = oldAttrs.src.override {
+      rev = "f5f0e7ce69405846a8f8bdad11cef2e2a7e99010";
+      hash = "sha256-n5RbGHtt2g627T/Tg8m3PjYIl9wfYTIcrplq1pdKAXk=";
+    };
+
+    # `test-application-window` is flaky on aarch64-linux
+    doCheck = false;
+  });
+in
+
+python3Packages.buildPythonApplication rec {
+  pname = "refine";
+  version = "0.4.0";
+  pyproject = false; # uses meson
+
+  src = fetchFromGitLab {
+    domain = "gitlab.gnome.org";
+    owner = "TheEvilSkeleton";
+    repo = "Refine";
+    tag = version;
+    hash = "sha256-dgp2a/+Du2mEPQ4EPmOPvKsklrWI2zD1rPJnhE7LetQ=";
+  };
+
+  nativeBuildInputs = [
+    appstream
+    blueprint-compiler
+    glib # For `glib-compile-schemas`
+    gtk4 # For `gtk-update-icon-cache`
+    meson
+    ninja
+    pkg-config
+    wrapGAppsHook4
+    python3
+    desktop-file-utils
+  ];
+
+  buildInputs = [
+    libxml2
+    libadwaita'
+  ];
+
+  dependencies =
+    [
+      libportal
+      libportal-gtk4
+    ]
+    ++ (with python3Packages; [
+      pygobject3
+    ]);
+
+  strictDeps = true;
+
+  mesonFlags = [ (lib.mesonBool "network_tests" false) ];
+
+  dontWrapGApps = true;
+
+  makeWrapperArgs = [ "\${gappsWrapperArgs[@]}" ];
+
+  # NOTE: `postCheck` is intentionally not used here, as the entire checkPhase
+  # is skipped by `buildPythonApplication`
+  # https://github.com/NixOS/nixpkgs/blob/9d4343b7b27a3e6f08fc22ead568233ff24bbbde/pkgs/development/interpreters/python/mk-python-derivation.nix#L296
+  postInstallCheck = ''
+    mesonCheckPhase
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Tweak various aspects of GNOME";
+    homepage = "https://gitlab.gnome.org/TheEvilSkeleton/Refine";
+    mainProgram = "refine";
+    platforms = lib.platforms.linux;
+    license = with lib.licenses; [ gpl3Plus ];
+    maintainers = with lib.maintainers; [
+      getchoo
+      aucub
+    ];
+  };
+}

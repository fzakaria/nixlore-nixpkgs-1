From: "Leah Amelia Chen" <hi@pluie.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] reminders: init at 4.0-unstable-2023-05-03
Date: Mon, 09 Dec 2024 22:16:25 +0000
Message-ID: <363748.patch.e099dfc072aa@nixpkgs.nixlore.dev>
In-Reply-To: <363748@nixpkgs.nixlore.dev>
References: <363748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363748/commits/e099dfc072aa0944278ee65c725b8d4e88ce54d6
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/reminders/package.nix | 84 +++++++++++++++++++++++++++
 1 file changed, 84 insertions(+)
 create mode 100644 pkgs/by-name/re/reminders/package.nix

diff --git a/pkgs/by-name/re/reminders/package.nix b/pkgs/by-name/re/reminders/package.nix
new file mode 100644
index 000000000000..8c3e747d2368
--- /dev/null
+++ b/pkgs/by-name/re/reminders/package.nix
@@ -0,0 +1,84 @@
+{
+  lib,
+  python3,
+  fetchFromGitHub,
+
+  meson,
+  ninja,
+  pkg-config,
+  appstream,
+  glib,
+  gtk4,
+  desktop-file-utils,
+  gobject-introspection,
+  wrapGAppsHook4,
+
+  libadwaita,
+  gsound,
+  webkitgtk_6_0,
+  libsecret,
+}:
+python3.pkgs.buildPythonApplication {
+  pname = "reminders";
+  # 4.0 release is pre-rebranding and still called "Remembrance"
+  version = "4.0-unstable-2023-05-03";
+  pyproject = false;
+
+  src = fetchFromGitHub {
+    owner = "remindersdevs";
+    repo = "Reminders";
+    rev = "f649ea653b43d3ff0ef331729eb043fbb912f6f7";
+    hash = "sha256-dhtspgHM+HWqDSNdF4O/NOyDGcL7aADsm0yT5MKjw3k=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    appstream # `appstreamcli`
+    glib # `glib-compile-schemas`
+    gtk4 # `gtk-update-icon-cache`
+    desktop-file-utils # `desktop-file-validate`
+    gobject-introspection
+    wrapGAppsHook4
+  ];
+
+  buildInputs = [
+    libadwaita
+    gsound
+    webkitgtk_6_0
+    libsecret
+  ];
+
+  dependencies = with python3.pkgs; [
+    pygobject3
+    msal
+    requests
+    caldav
+    icalendar
+    setuptools # `pkg_resources`
+  ];
+
+  dontWrapGApps = true;
+  makeWrapperArgs = [ "\${gappsWrapperArgs[@]}" ];
+
+  postFixup = ''
+    wrapPythonProgramsIn $out/libexec $out $pythonPath
+  '';
+
+  # NOTE: `postCheck` is intentionally not used here, as the entire checkPhase
+  # is skipped by `buildPythonApplication`
+  # https://github.com/NixOS/nixpkgs/blob/9d4343b7b27a3e6f08fc22ead568233ff24bbbde/pkgs/development/interpreters/python/mk-python-derivation.nix#L296
+  postInstallCheck = ''
+    mesonCheckPhase
+  '';
+
+  meta = {
+    description = "Open source reminder app";
+    homepage = "https://github.com/remindersdevs/Reminders";
+    license = with lib.licenses; [ gpl3Plus ];
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ pluiedev ];
+    mainProgram = "reminders";
+  };
+}

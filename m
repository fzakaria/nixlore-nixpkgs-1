From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] setzer: move to pkgs/by-name
Date: Tue, 27 Aug 2024 04:10:49 +0000
Message-ID: <337623.patch.6c4cdee251da@nixpkgs.nixlore.dev>
In-Reply-To: <337623@nixpkgs.nixlore.dev>
References: <337623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337623/commits/6c4cdee251da5cb0dc0d9681ec0528e8ea6075ed
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/setzer/default.nix | 81 --------------------
 pkgs/by-name/se/setzer/package.nix           | 81 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 -
 3 files changed, 81 insertions(+), 83 deletions(-)
 delete mode 100644 pkgs/applications/editors/setzer/default.nix
 create mode 100644 pkgs/by-name/se/setzer/package.nix

diff --git a/pkgs/applications/editors/setzer/default.nix b/pkgs/applications/editors/setzer/default.nix
deleted file mode 100644
index ee05b4cd00d1..000000000000
--- a/pkgs/applications/editors/setzer/default.nix
+++ /dev/null
@@ -1,81 +0,0 @@
-{
-  appstream,
-  appstream-glib,
-  desktop-file-utils,
-  fetchFromGitHub,
-  gettext,
-  gobject-introspection,
-  gtk4,
-  gtksourceview5,
-  lib,
-  libadwaita,
-  libportal,
-  librsvg,
-  meson,
-  ninja,
-  poppler_gi,
-  python3Packages,
-  webkitgtk_6_0,
-  wrapGAppsHook4,
-}:
-
-python3Packages.buildPythonApplication rec {
-  pname = "setzer";
-  version = "66";
-  pyproject = false;
-
-  src = fetchFromGitHub {
-    owner = "cvfosammmm";
-    repo = "Setzer";
-    rev = "refs/tags/v${version}";
-    hash = "sha256-hqwwDR9jCk2XptcqpaReZ73jqpq4JpYD3Rc2OmrEPxg=";
-  };
-
-  nativeBuildInputs = [
-    meson
-    ninja
-    gettext
-    appstream # for appstreamcli
-    appstream-glib
-    wrapGAppsHook4
-    desktop-file-utils
-    gobject-introspection
-  ];
-
-  buildInputs = [
-    gtk4
-    gtksourceview5
-    libadwaita
-    libportal
-    librsvg
-    poppler_gi
-    webkitgtk_6_0
-  ];
-
-  dependencies = with python3Packages; [
-    bibtexparser
-    numpy
-    pdfminer-six
-    pexpect
-    pillow
-    pycairo
-    pygobject3
-    pyxdg
-  ];
-
-  checkPhase = ''
-    runHook preCheck
-
-    meson test --print-errorlogs
-
-    runHook postCheck
-  '';
-
-  meta = {
-    description = "LaTeX editor written in Python with Gtk";
-    mainProgram = "setzer";
-    homepage = "https://www.cvfosammmm.org/setzer/";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ dotlambda ];
-  };
-}
diff --git a/pkgs/by-name/se/setzer/package.nix b/pkgs/by-name/se/setzer/package.nix
new file mode 100644
index 000000000000..ee05b4cd00d1
--- /dev/null
+++ b/pkgs/by-name/se/setzer/package.nix
@@ -0,0 +1,81 @@
+{
+  appstream,
+  appstream-glib,
+  desktop-file-utils,
+  fetchFromGitHub,
+  gettext,
+  gobject-introspection,
+  gtk4,
+  gtksourceview5,
+  lib,
+  libadwaita,
+  libportal,
+  librsvg,
+  meson,
+  ninja,
+  poppler_gi,
+  python3Packages,
+  webkitgtk_6_0,
+  wrapGAppsHook4,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "setzer";
+  version = "66";
+  pyproject = false;
+
+  src = fetchFromGitHub {
+    owner = "cvfosammmm";
+    repo = "Setzer";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-hqwwDR9jCk2XptcqpaReZ73jqpq4JpYD3Rc2OmrEPxg=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    gettext
+    appstream # for appstreamcli
+    appstream-glib
+    wrapGAppsHook4
+    desktop-file-utils
+    gobject-introspection
+  ];
+
+  buildInputs = [
+    gtk4
+    gtksourceview5
+    libadwaita
+    libportal
+    librsvg
+    poppler_gi
+    webkitgtk_6_0
+  ];
+
+  dependencies = with python3Packages; [
+    bibtexparser
+    numpy
+    pdfminer-six
+    pexpect
+    pillow
+    pycairo
+    pygobject3
+    pyxdg
+  ];
+
+  checkPhase = ''
+    runHook preCheck
+
+    meson test --print-errorlogs
+
+    runHook postCheck
+  '';
+
+  meta = {
+    description = "LaTeX editor written in Python with Gtk";
+    mainProgram = "setzer";
+    homepage = "https://www.cvfosammmm.org/setzer/";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ dotlambda ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fa33de7ebdff..38fad63adff5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12435,8 +12435,6 @@ with pkgs;
 
   setserial = callPackage ../tools/system/setserial { };
 
-  setzer = callPackage ../applications/editors/setzer { };
-
   seqdiag = with python3Packages; toPythonApplication seqdiag;
 
   sequoia-sqv = callPackage ../tools/security/sequoia-sqv { };

From: "Leah Amelia Chen" <hi@pluie.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] inkscape-extensions.inkstitch: init at 3.1.0
Date: Mon, 25 Nov 2024 13:42:46 +0000
Message-ID: <358993.patch.baba1ca0943e@nixpkgs.nixlore.dev>
In-Reply-To: <358993@nixpkgs.nixlore.dev>
References: <358993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358993/commits/baba1ca0943e00d69fd31de094ed6d23b2f910c4
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../graphics/inkscape/extensions.nix          |  1 +
 .../inkscape/extensions/inkstitch/default.nix | 72 +++++++++++++++++++
 2 files changed, 73 insertions(+)
 create mode 100644 pkgs/applications/graphics/inkscape/extensions/inkstitch/default.nix

diff --git a/pkgs/applications/graphics/inkscape/extensions.nix b/pkgs/applications/graphics/inkscape/extensions.nix
index 4499792cbbd0..56082f1e4a93 100644
--- a/pkgs/applications/graphics/inkscape/extensions.nix
+++ b/pkgs/applications/graphics/inkscape/extensions.nix
@@ -44,6 +44,7 @@
     mkdir -p $out/share/inkscape/extensions
     cp ${inkcut}/share/inkscape/extensions/* $out/share/inkscape/extensions
   '');
+  inkstitch = callPackage ./extensions/inkstitch { };
   silhouette = callPackage ./extensions/silhouette { };
   textext = callPackage ./extensions/textext {
     pdflatex = texlive.combined.scheme-basic;
diff --git a/pkgs/applications/graphics/inkscape/extensions/inkstitch/default.nix b/pkgs/applications/graphics/inkscape/extensions/inkstitch/default.nix
new file mode 100644
index 000000000000..0b07ee67a5f0
--- /dev/null
+++ b/pkgs/applications/graphics/inkscape/extensions/inkstitch/default.nix
@@ -0,0 +1,72 @@
+{
+  lib,
+  python3,
+  fetchFromGitHub,
+  gettext,
+}:
+let
+  version = "3.1.0";
+in
+python3.pkgs.buildPythonApplication {
+  pname = "inkstitch";
+  inherit version;
+  pyproject = false; # Uses a Makefile (yikes)
+
+  src = fetchFromGitHub {
+    owner = "inkstitch";
+    repo = "inkstitch";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-CGhJsDRhElgemNv2BXqZr6Vi5EyBArFak7Duz545ivY=";
+  };
+
+  nativeBuildInputs = [
+    gettext
+  ];
+
+  dependencies =
+    with python3.pkgs;
+    [
+      pyembroidery
+      inkex
+      wxpython
+      networkx
+      shapely
+      lxml
+      appdirs
+      numpy
+      jinja2
+      requests
+      # Upstream wants colormath2 yet still refers to it as colormath. Curious.
+      colormath
+      flask
+      fonttools
+      trimesh
+      scipy
+      diskcache
+      flask-cors
+    ]
+    # Inkstitch uses the builtin tomllib instead when Python >=3.11
+    ++ lib.optional (pythonOlder "3.11") tomli;
+
+  makeFlags = [ "manual" ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/inkscape/extensions
+    cp -a inx $out/share/inkscape/extensions/inkstitch
+
+    runHook postInstall
+  '';
+
+  nativeCheckInputs = with python3.pkgs; [
+    pytestCheckHook
+  ];
+
+  meta = {
+    description = "Inkscape extension for machine embroidery design";
+    homepage = "https://inkstitch.org/";
+    license = with lib.licenses; [ gpl3Plus ];
+    maintainers = with lib.maintainers; [ pluiedev ];
+  };
+}

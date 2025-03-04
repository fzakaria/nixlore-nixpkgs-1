From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_4/6]_fluxviz_=E2=86=92_fluxvis_(typo)?=
Date: Tue, 04 Mar 2025 22:03:11 +0000
Message-ID: <387118.patch.12353bf18cf2@nixpkgs.nixlore.dev>
In-Reply-To: <387118@nixpkgs.nixlore.dev>
References: <387118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387118/commits/12353bf18cf2a253379b1cde64c6847262689ac4
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/fluxvis/package.nix | 44 +++++++++++++++++++++++++++++
 pkgs/by-name/fl/fluxviz/package.nix | 44 -----------------------------
 2 files changed, 44 insertions(+), 44 deletions(-)
 create mode 100644 pkgs/by-name/fl/fluxvis/package.nix
 delete mode 100644 pkgs/by-name/fl/fluxviz/package.nix

diff --git a/pkgs/by-name/fl/fluxvis/package.nix b/pkgs/by-name/fl/fluxvis/package.nix
new file mode 100644
index 000000000000..3fb9557b4040
--- /dev/null
+++ b/pkgs/by-name/fl/fluxvis/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  python3,
+  fetchFromGitHub,
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "fluxvis";
+  version = "1.0.0.alpha.4-unstable-2024-11-08";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "adafruit";
+    repo = "fluxvis";
+    rev = "cc567b8611af0f1110efd19b853516b00663155e";
+    hash = "sha256-YySlyfN1JDNyBycATXLWxpqmNYPQH2aEQY6kJ3pjTTU=";
+  };
+
+  # Can't be handled by pythonRelaxDepsHook; clean up when #382125 lands
+  prePatch = ''
+    sed -i '/setuptools_scm\[toml\]/d' pyproject.toml
+  '';
+
+  build-system = with python3.pkgs; [
+    setuptools
+    wheel
+  ];
+
+  dependencies = with python3.pkgs; [
+    click
+    numpy
+    scikit-image
+  ];
+
+  pythonImportsCheck = [ "fluxvis" ];
+
+  meta = {
+    description = "A magnetic flux visualizer for Greazeweazle-compatible floppy images";
+    homepage = "https://github.com/adafruit/fluxvis/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ nicoo ];
+    mainProgram = "fluxvis";
+  };
+}
diff --git a/pkgs/by-name/fl/fluxviz/package.nix b/pkgs/by-name/fl/fluxviz/package.nix
deleted file mode 100644
index 3fb9557b4040..000000000000
--- a/pkgs/by-name/fl/fluxviz/package.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-{
-  lib,
-  python3,
-  fetchFromGitHub,
-}:
-
-python3.pkgs.buildPythonApplication rec {
-  pname = "fluxvis";
-  version = "1.0.0.alpha.4-unstable-2024-11-08";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "adafruit";
-    repo = "fluxvis";
-    rev = "cc567b8611af0f1110efd19b853516b00663155e";
-    hash = "sha256-YySlyfN1JDNyBycATXLWxpqmNYPQH2aEQY6kJ3pjTTU=";
-  };
-
-  # Can't be handled by pythonRelaxDepsHook; clean up when #382125 lands
-  prePatch = ''
-    sed -i '/setuptools_scm\[toml\]/d' pyproject.toml
-  '';
-
-  build-system = with python3.pkgs; [
-    setuptools
-    wheel
-  ];
-
-  dependencies = with python3.pkgs; [
-    click
-    numpy
-    scikit-image
-  ];
-
-  pythonImportsCheck = [ "fluxvis" ];
-
-  meta = {
-    description = "A magnetic flux visualizer for Greazeweazle-compatible floppy images";
-    homepage = "https://github.com/adafruit/fluxvis/";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ nicoo ];
-    mainProgram = "fluxvis";
-  };
-}

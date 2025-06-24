From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/13] python3Packages.plover-dev: init at 5.0.0.dev2
Date: Tue, 24 Jun 2025 14:52:11 +0000
Message-ID: <419593.patch.364c7e06000f@nixpkgs.nixlore.dev>
In-Reply-To: <419593@nixpkgs.nixlore.dev>
References: <419593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419593/commits/364c7e06000fec5ecb7470f2cf61a5665fcb847f
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/plover-dev/default.nix     | 68 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  5 ++
 2 files changed, 73 insertions(+)
 create mode 100644 pkgs/development/python-modules/plover-dev/default.nix

diff --git a/pkgs/development/python-modules/plover-dev/default.nix b/pkgs/development/python-modules/plover-dev/default.nix
new file mode 100644
index 000000000000..4b43bd1bee36
--- /dev/null
+++ b/pkgs/development/python-modules/plover-dev/default.nix
@@ -0,0 +1,68 @@
+{
+  lib,
+  fetchFromGitHub,
+  writeShellScriptBin,
+  plover,
+  python3Packages,
+  pkginfo,
+  packaging,
+  psutil,
+  pygments,
+  readme-renderer,
+  requests-cache,
+  requests-futures,
+  # Qt
+  pyqt,
+  qtbase,
+  wrapQtAppsHook,
+}:
+
+(plover.override {
+  inherit wrapQtAppsHook pyqt;
+}).overridePythonAttrs
+  (oldAttrs: rec {
+    version = "5.0.0.dev2";
+
+    src = fetchFromGitHub {
+      owner = "openstenoproject";
+      repo = "plover";
+      tag = "v${version}";
+      hash = "sha256-PZwxVrdQPhgbj+YmWZIUETngeJGs6IQty0hY43tLQO0=";
+    };
+
+    # pythonRelaxDeps seemingly doesn't work here
+    postPatch = oldAttrs.postPatch + ''
+      sed -i /PySide6-Essentials/d pyproject.toml
+    '';
+
+    build-system = oldAttrs.build-system ++ [
+      # Replacement for missing pyside6-essentials tools,
+      # workaround for https://github.com/NixOS/nixpkgs/issues/277849.
+      # Ideally this would be solved in pyside6 itself but I spent four
+      # hours trying to untangle its build system before giving up. If
+      # anyone wants to spend the time fixing it feel free to request
+      # me (@Pandapip1) as a reviewer.
+      (writeShellScriptBin "pyside6-uic" ''
+        exec ${qtbase}/libexec/uic -g python "$@"
+      '')
+      (writeShellScriptBin "pyside6-rcc" ''
+        exec ${qtbase}/libexec/rcc -g python "$@"
+      '')
+    ];
+
+    dependencies =
+      oldAttrs.dependencies
+      ++ [
+        packaging
+        pkginfo
+        psutil
+        pygments
+        qtbase
+        readme-renderer
+        requests-cache
+        requests-futures
+      ]
+      ++ readme-renderer.optional-dependencies.md;
+
+    meta.description = oldAttrs.meta.description + " (Development version)";
+  })
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 146aafcc6f13..5174b6728159 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12349,6 +12349,11 @@ self: super: with self; {
     pyqt = self.pyqt5;
   };
 
+  plover-dev = callPackage ../development/python-modules/plover-dev {
+    inherit (pkgs.qt6) wrapQtAppsHook qtbase;
+    pyqt = self.pyside6;
+  };
+
   plover-stroke = callPackage ../development/python-modules/plover-stroke { };
 
   pluggy = callPackage ../development/python-modules/pluggy { };

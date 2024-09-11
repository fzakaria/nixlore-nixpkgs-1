From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] emiluaPlugins.qt5: init at 1.0.1
Date: Wed, 11 Sep 2024 01:05:58 +0000
Message-ID: <341130.patch.6f3735f3829b@nixpkgs.nixlore.dev>
In-Reply-To: <341130@nixpkgs.nixlore.dev>
References: <341130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341130/commits/6f3735f3829be2cc0b562c4990d93d6fb2457b35
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: lucasew <lucas59356@gmail.com>
---
 .../emilua-plugins/qt5/basic_test.lua         | 12 +++
 .../emilua-plugins/qt5/default.nix            | 87 +++++++++++++++++++
 pkgs/top-level/emilua-plugins.nix             |  1 +
 3 files changed, 100 insertions(+)
 create mode 100644 pkgs/development/emilua-plugins/qt5/basic_test.lua
 create mode 100644 pkgs/development/emilua-plugins/qt5/default.nix

diff --git a/pkgs/development/emilua-plugins/qt5/basic_test.lua b/pkgs/development/emilua-plugins/qt5/basic_test.lua
new file mode 100644
index 000000000000..5e37771a1ca5
--- /dev/null
+++ b/pkgs/development/emilua-plugins/qt5/basic_test.lua
@@ -0,0 +1,12 @@
+local qt = require 'qt5'
+local qml = qt.load_qml(byte_span.append([[
+    import QtQml 2.0
+    QtObject {
+        function foobar(a: int, b: int): int {
+            return a + b
+        }
+    }
+]]))
+assert(qml.object('foobar(int,int)', 1, 2), 3)
+
+print("done 👍")
diff --git a/pkgs/development/emilua-plugins/qt5/default.nix b/pkgs/development/emilua-plugins/qt5/default.nix
new file mode 100644
index 000000000000..95b8919f723c
--- /dev/null
+++ b/pkgs/development/emilua-plugins/qt5/default.nix
@@ -0,0 +1,87 @@
+{
+  lib,
+  stdenv,
+  meson,
+  ninja,
+  fetchFromGitLab,
+  gperf,
+  gawk,
+  gitUpdater,
+  pkg-config,
+  boost,
+  luajit_openresty,
+  asciidoctor,
+  libsForQt5,
+  emilua,
+  liburing,
+  fmt,
+  runCommand,
+  xvfb-run,
+  qt5, # this
+}:
+
+stdenv.mkDerivation rec {
+  pname = "emilua-qt5";
+  version = "1.0.1";
+
+  src = fetchFromGitLab {
+    owner = "emilua";
+    repo = "qt5";
+    rev = "v${version}";
+    hash = "sha256-FkBfzGzUX7dvHjWRBjVwppU4jZBbY02gP+fIta8mjIw=";
+  };
+
+  buildInputs = [
+    luajit_openresty
+    boost
+    libsForQt5.qtdeclarative
+    emilua
+    liburing
+    fmt
+    libsForQt5.qtbase
+  ];
+
+  nativeBuildInputs = [
+    gperf
+    gawk
+    pkg-config
+    asciidoctor
+    meson
+    ninja
+    libsForQt5.wrapQtAppsHook
+    libsForQt5.qttools
+  ];
+
+  passthru = {
+    updateScript = gitUpdater { rev-prefix = "v"; };
+    tests.basic =
+      runCommand "test-basic-qt5"
+        {
+          buildInputs = [
+            emilua
+            qt5
+            libsForQt5.wrapQtAppsHook
+            xvfb-run
+          ];
+          dontWrapQtApps = true;
+        }
+        ''
+          makeWrapper ${lib.getExe emilua} payload \
+            ''${qtWrapperArgs[@]} \
+            --add-flags ${./basic_test.lua}
+          xvfb-run ./payload
+          touch $out
+        '';
+  };
+
+  meta = with lib; {
+    description = "Qt5 bindings for Emilua";
+    homepage = "https://emilua.org/";
+    license = licenses.boost;
+    maintainers = with maintainers; [
+      manipuladordedados
+      lucasew
+    ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/emilua-plugins.nix b/pkgs/top-level/emilua-plugins.nix
index a4387b18e653..82e779359546 100644
--- a/pkgs/top-level/emilua-plugins.nix
+++ b/pkgs/top-level/emilua-plugins.nix
@@ -9,4 +9,5 @@ emilua:
 (lib.makeScope newScope (self: {
   inherit emilua;
   beast = self.callPackage ../development/emilua-plugins/beast { };
+  qt5 = self.callPackage ../development/emilua-plugins/qt5 { };
 }))

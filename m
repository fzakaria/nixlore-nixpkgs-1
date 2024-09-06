From: "Valter Nazianzeno" <manipuladordedados@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] emiluaPlugins.qt5: init at 1.0.1
Date: Fri, 06 Sep 2024 22:01:18 +0000
Message-ID: <340201.patch.9817e538c262@nixpkgs.nixlore.dev>
In-Reply-To: <340201@nixpkgs.nixlore.dev>
References: <340201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340201/commits/9817e538c262d8434271d9ec935140daf1d0ad79
X-GitHub-Login: manipuladordedados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emilua-plugins/qt5/default.nix            | 36 +++++++++++++++++++
 pkgs/top-level/emilua-plugins.nix             |  1 +
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/emilua-plugins/qt5/default.nix

diff --git a/pkgs/development/emilua-plugins/qt5/default.nix b/pkgs/development/emilua-plugins/qt5/default.nix
new file mode 100644
index 000000000000..46911fc8bd13
--- /dev/null
+++ b/pkgs/development/emilua-plugins/qt5/default.nix
@@ -0,0 +1,36 @@
+{ lib, stdenv, meson, ninja, fetchFromGitLab, gperf, gawk, pkg-config, boost
+, luajit_openresty, asciidoctor, qt5, emilua, liburing, fmt }:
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
+  buildInputs =
+    [ luajit_openresty boost qt5.qtdeclarative emilua liburing fmt qt5.qtbase ];
+
+  nativeBuildInputs = [
+    gperf
+    gawk
+    pkg-config
+    asciidoctor
+    meson
+    ninja
+    qt5.wrapQtAppsHook
+    qt5.qttools
+  ];
+
+  meta = with lib; {
+    description = "Qt5 bindings for Emilua";
+    homepage = "https://emilua.org/";
+    license = licenses.boost;
+    maintainers = with maintainers; [ manipuladordedados ];
+    platforms = platforms.linux;
+  };
+}
\ No newline at end of file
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

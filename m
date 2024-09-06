From: "Valter Nazianzeno" <manipuladordedados@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] emiluaPlugins.qt6: init at 1.0.3
Date: Fri, 06 Sep 2024 22:01:19 +0000
Message-ID: <340201.patch.ba500f45d371@nixpkgs.nixlore.dev>
In-Reply-To: <340201@nixpkgs.nixlore.dev>
References: <340201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340201/commits/ba500f45d37156fe3579e07cf49aec9393682e42
X-GitHub-Login: manipuladordedados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emilua-plugins/qt6/default.nix            | 45 +++++++++++++++++++
 pkgs/top-level/emilua-plugins.nix             |  1 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/emilua-plugins/qt6/default.nix

diff --git a/pkgs/development/emilua-plugins/qt6/default.nix b/pkgs/development/emilua-plugins/qt6/default.nix
new file mode 100644
index 000000000000..76d2184ca9c4
--- /dev/null
+++ b/pkgs/development/emilua-plugins/qt6/default.nix
@@ -0,0 +1,45 @@
+{ lib, stdenv, fetchFromGitLab, asciidoctor, ninja, gperf, gawk, pkg-config
+, cmake, boost, luajit_openresty, fmt, meson, emilua, qt6, openssl, liburing }:
+
+stdenv.mkDerivation rec {
+  pname = "emilua-qt6";
+  version = "1.0.3";
+
+  src = fetchFromGitLab {
+    owner = "emilua";
+    repo = "qt6";
+    rev = "v${version}";
+    hash = "sha256-azMnM17HQMzC0ExgWurQzbR3fX9EwBRSu4kVTm3U2Ic=";
+  };
+
+  buildInputs = [
+    boost
+    luajit_openresty
+    emilua
+    fmt
+    openssl
+    liburing
+    qt6.qtdeclarative
+    qt6.qtbase
+  ];
+
+  nativeBuildInputs = [
+    gperf
+    gawk
+    asciidoctor
+    pkg-config
+    cmake
+    meson
+    ninja
+    qt6.wrapQtAppsHook
+    qt6.qttools
+  ];
+
+  meta = with lib; {
+    description = "Qt6 bindings for Emilua";
+    homepage = "https://emilua.org/";
+    license = licenses.boost;
+    maintainers = with maintainers; [ manipuladordedados ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/emilua-plugins.nix b/pkgs/top-level/emilua-plugins.nix
index 82e779359546..eb220d4b3ab7 100644
--- a/pkgs/top-level/emilua-plugins.nix
+++ b/pkgs/top-level/emilua-plugins.nix
@@ -10,4 +10,5 @@ emilua:
   inherit emilua;
   beast = self.callPackage ../development/emilua-plugins/beast { };
   qt5 = self.callPackage ../development/emilua-plugins/qt5 { };
+  qt6 = self.callPackage ../development/emilua-plugins/qt6 { };
 }))

From: "rewine" <luhongxu@deepin.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/19] deepin.dde-api-proxy: init at 1.0.16
Date: Fri, 30 Aug 2024 13:13:14 +0000
Message-ID: <338402.patch.76c5a31efefa@nixpkgs.nixlore.dev>
In-Reply-To: <338402@nixpkgs.nixlore.dev>
References: <338402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338402/commits/76c5a31efefa16825c26da6811597ba2edb06257
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../deepin/core/dde-api-proxy/default.nix     | 50 +++++++++++++++++++
 pkgs/desktops/deepin/default.nix              |  1 +
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/desktops/deepin/core/dde-api-proxy/default.nix

diff --git a/pkgs/desktops/deepin/core/dde-api-proxy/default.nix b/pkgs/desktops/deepin/core/dde-api-proxy/default.nix
new file mode 100644
index 000000000000..a46ead0f6e7c
--- /dev/null
+++ b/pkgs/desktops/deepin/core/dde-api-proxy/default.nix
@@ -0,0 +1,50 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  libsForQt5,
+  dtkcore,
+  coreutils,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "dde-api-proxy";
+  version = "1.0.16";
+
+  src = fetchFromGitHub {
+    owner = "linuxdeepin";
+    repo = "dde-api-proxy";
+    rev = version;
+    hash = "sha256-kWodNftOPLIiQNPHAIC9p3VHFAis8FAI7vLJTqahAtU=";
+  };
+
+  postPatch = ''
+    for file in $(grep -rl "/usr/bin/false"); do
+      substituteInPlace $file --replace-fail "/usr/bin/false" "${coreutils}/bin/false"
+    done
+    for file in $(grep -rl "/usr/lib/dde-api-proxy"); do
+      substituteInPlace $file --replace-fail "/usr/lib/dde-api-proxy" "$out/lib/dde-api-proxy"
+    done
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    libsForQt5.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    dtkcore
+    libsForQt5.qtbase
+  ];
+
+  meta = {
+    description = "Proxy service for dde";
+    homepage = "https://github.com/linuxdeepin/dde-api-proxy";
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.linux;
+    maintainers = lib.teams.deepin.members;
+  };
+}
diff --git a/pkgs/desktops/deepin/default.nix b/pkgs/desktops/deepin/default.nix
index 4d3ca683845a..d65299696e04 100644
--- a/pkgs/desktops/deepin/default.nix
+++ b/pkgs/desktops/deepin/default.nix
@@ -62,6 +62,7 @@ let
       dde-shell = callPackage ./core/dde-shell { };
       dde-grand-search = callPackage ./core/dde-grand-search { };
       dde-tray-loader = callPackage ./core/dde-tray-loader { };
+      dde-api-proxy = callPackage ./core/dde-api-proxy { };
 
       #### Dtk Application
       deepin-album = callPackage ./apps/deepin-album { };

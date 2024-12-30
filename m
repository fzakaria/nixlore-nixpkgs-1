From: =?utf-8?q?Niklas_Hamb=C3=BCchen?= <mail@nh2.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] veroroute: init at 2.39
Date: Mon, 30 Dec 2024 10:13:00 +0000
Message-ID: <369345.patch.b448c6cf164c@nixpkgs.nixlore.dev>
In-Reply-To: <369345@nixpkgs.nixlore.dev>
References: <369345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369345/commits/b448c6cf164cce096db2a5a9c5ce1f50c1d5fafe
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/veroroute/package.nix | 38 +++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/ve/veroroute/package.nix

diff --git a/pkgs/by-name/ve/veroroute/package.nix b/pkgs/by-name/ve/veroroute/package.nix
new file mode 100644
index 000000000000..502cb79e1001
--- /dev/null
+++ b/pkgs/by-name/ve/veroroute/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  libsForQt5,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "veroroute";
+  version = "2.39";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/veroroute/veroroute-${finalAttrs.version}.tar.gz";
+    hash = "sha256-+qX8NFkPkQGW29uQUEuetgW3muDP56lMJgrGCAo+5pc=";
+  };
+
+  nativeBuildInputs = [
+    libsForQt5.qmake
+    libsForQt5.wrapQtAppsHook
+  ];
+  buildInputs = [
+    libsForQt5.qtbase
+  ];
+
+  preConfigure = ''
+    cd Src/
+  '';
+
+  meta = {
+    description = "Qt based Veroboard/Perfboard/PCB layout and routing application";
+    homepage = "https://sourceforge.net/projects/veroroute";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [
+      nh2
+    ];
+    platforms = lib.platforms.linux;
+  };
+})

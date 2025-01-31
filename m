From: "normalc" <normalc@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] libxmlxx5: init at 5.4
Date: Fri, 31 Jan 2025 20:44:02 +0000
Message-ID: <378350.patch.b857181f83c7@nixpkgs.nixlore.dev>
In-Reply-To: <378350@nixpkgs.nixlore.dev>
References: <378350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378350/commits/b857181f83c7f5f589a7e108b2a0d1bebca7834a
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libxmlxx5/package.nix | 40 +++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/li/libxmlxx5/package.nix

diff --git a/pkgs/by-name/li/libxmlxx5/package.nix b/pkgs/by-name/li/libxmlxx5/package.nix
new file mode 100644
index 000000000000..52704f127edb
--- /dev/null
+++ b/pkgs/by-name/li/libxmlxx5/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  pkg-config,
+  libxml2,
+  glibmm,
+  meson,
+  ninja,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "libxmlxx5";
+  version = "5.4";
+
+  src = fetchurl {
+    url = "https://download.gnome.org/sources/libxml++/${version}/libxml++-${lib.versions.pad 3 version}.tar.xz";
+    hash = "sha256-6aI8Q2aGqUaY0hOOa8uvhJEh1jv6D1DcNP77/XlWaEg=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    meson
+    ninja
+  ];
+
+  buildInputs = [ glibmm ];
+
+  propagatedBuildInputs = [ libxml2 ];
+
+  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
+
+  meta = {
+    description = "C++ wrapper for the libxml2 XML parser library";
+    homepage = "https://libxmlplusplus.sourceforge.net/";
+    license = lib.licenses.lgpl2Plus;
+    maintainers = [ lib.maintainers.normalcea ];
+    platforms = lib.platforms.unix;
+  };
+}

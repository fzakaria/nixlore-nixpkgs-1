From: "John D. Boy" <2187261+jboynyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] guile-websocket: init at 0.2.0
Date: Fri, 14 Feb 2025 13:55:40 +0000
Message-ID: <382055.patch.7e0e8348477a@nixpkgs.nixlore.dev>
In-Reply-To: <382055@nixpkgs.nixlore.dev>
References: <382055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382055/commits/7e0e8348477af10906295607aac323a4af8d1aad
X-GitHub-Login: jboynyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gu/guile-websocket/package.nix | 40 +++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/gu/guile-websocket/package.nix

diff --git a/pkgs/by-name/gu/guile-websocket/package.nix b/pkgs/by-name/gu/guile-websocket/package.nix
new file mode 100644
index 000000000000..92823b8fd3f8
--- /dev/null
+++ b/pkgs/by-name/gu/guile-websocket/package.nix
@@ -0,0 +1,40 @@
+{
+  lib
+, stdenv
+, fetchurl
+, guile
+, guile-gnutls
+, pkg-config
+}:
+
+stdenv.mkDerivation rec {
+  pname = "guile-websocket";
+  version = "0.2.0";
+
+  src = fetchurl {
+    url = "https://files.dthompson.us/guile-websocket/guile-websocket-${version}.tar.gz";
+    hash = "sha256-7jxj+I5WpqtGu99zrzl92eIZUThy69A4CsLzXnp4dpA=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+  buildInputs = [
+    guile-gnutls
+    guile
+  ];
+
+  makeFlags = [
+    "GUILE_AUTO_COMPILE=0"
+  ];
+
+  meta = {
+    homepage = "https://dthompson.us/projects/guile-websocket.html";
+    description = "An implementation of the WebSocket protocol for Guile";
+    license = lib.licenses.lgpl3Plus;
+    maintainers = with lib.maintainers; [
+      jboy
+    ];
+    platforms = lib.platforms.all;
+  };
+}

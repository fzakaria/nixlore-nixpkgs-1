From: "binarydigitz01" <binarydigitz01@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] guile-websocket: init at 0.2.0
Date: Tue, 11 Feb 2025 13:55:13 +0000
Message-ID: <381168.patch.512644d83d4b@nixpkgs.nixlore.dev>
In-Reply-To: <381168@nixpkgs.nixlore.dev>
References: <381168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381168/commits/512644d83d4b871d1d09c1a87f223644e2c650c2
X-GitHub-Login: binarydigitz01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gu/guile-websocket/package.nix | 40 +++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/gu/guile-websocket/package.nix

diff --git a/pkgs/by-name/gu/guile-websocket/package.nix b/pkgs/by-name/gu/guile-websocket/package.nix
new file mode 100644
index 000000000000..9c2a8ec5a38e
--- /dev/null
+++ b/pkgs/by-name/gu/guile-websocket/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  guile,
+  guile-gnutls,
+  texinfo,
+  pkg-config,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "guile-websocket";
+  version = "0.2.0";
+
+  src = fetchurl {
+    url = "https://files.dthompson.us/releases/guile-websocket/guile-websocket-${finalAttrs.version}.tar.gz";
+    hash = "sha256-7jxj+I5WpqtGu99zrzl92eIZUThy69A4CsLzXnp4dpA=";
+  };
+
+  strictDeps = true;
+  nativeBuildInputs = [
+    guile
+    pkg-config
+    texinfo
+  ];
+  buildInputs = [
+    guile
+    guile-gnutls
+  ];
+  doCheck = true;
+  makeFlags = [ "GUILE_AUTO_COMPILE=0" ];
+
+  meta = {
+    description = "Provides an implementation of the WebSocket protocol in Guile";
+    homepage = "https://dthompson.us/projects/guile-websocket.html";
+    license = lib.licenses.lgpl3Plus;
+    maintainers = with lib.maintainers; [ binarydigitz01 ];
+    platforms = lib.platforms.all;
+  };
+})

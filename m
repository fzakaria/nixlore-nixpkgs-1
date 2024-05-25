From: "Ekaagr Chaudharee" <34109419+id-ekaagr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dot-cursor: Red dot cursor for everything on windows and linux, designed for simplicity and focus.
Date: Sat, 25 May 2024 11:06:04 +0000
Message-ID: <314556.patch.dc060ca6fc9e@nixpkgs.nixlore.dev>
In-Reply-To: <314556@nixpkgs.nixlore.dev>
References: <314556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314556/commits/dc060ca6fc9e8ee558db54fd6ebe9578a0ce623c
X-GitHub-Login: id-ekaagr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Red dot cursor for everything on windows and linux, designed for simplicity and focus.
---
 pkgs/data/icons/dot-cursor/default.nix | 29 ++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)
 create mode 100644 pkgs/data/icons/dot-cursor/default.nix

diff --git a/pkgs/data/icons/dot-cursor/default.nix b/pkgs/data/icons/dot-cursor/default.nix
new file mode 100644
index 000000000000..9918eb953d4a
--- /dev/null
+++ b/pkgs/data/icons/dot-cursor/default.nix
@@ -0,0 +1,29 @@
+{ lib
+, stdenv
+, fetchzip
+}:
+
+stdenv.mkDerivation rec {
+  pname = "dot-cursor";
+  version = "1.4";
+
+  src = fetchzip {
+    url = "https://github.com/id-ekaagr/dot-cursor/releases/download/x/${pname}-${version}.tar.gz";
+    hash = "sha256-VPMt5zuKCyP4b0NosuO+pq0Cvjl9+95vX+NUTazK9Sw=";
+  };
+
+  installPhase = ''
+    install -dm 0755 $out/share/icons
+    cp -pr dot-* $out/share/icons/
+  '';
+
+  meta = with lib; {
+    description = "Red dot cursor for everything on windows and linux, designed for simplicity and focus.";
+    homepage = "https://github.com/id-ekaagr/dot-cursor";
+    license = licenses.gpl3;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [
+      id-ekaagr
+    ];
+  };
+}

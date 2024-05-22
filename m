From: "Ekaagr Chaudharee" <34109419+id-ekaagr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] dot-cursors package added.
Date: Wed, 22 May 2024 07:22:38 +0000
Message-ID: <313588.patch.9d365d3e119e@nixpkgs.nixlore.dev>
In-Reply-To: <313588@nixpkgs.nixlore.dev>
References: <313588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313588/commits/9d365d3e119e0b239bdc018f6ff7571292ac31c0
X-GitHub-Login: id-ekaagr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/icons/dot-cursor/default.nix | 30 ++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/data/icons/dot-cursor/default.nix

diff --git a/pkgs/data/icons/dot-cursor/default.nix b/pkgs/data/icons/dot-cursor/default.nix
new file mode 100644
index 000000000000..b006e520a089
--- /dev/null
+++ b/pkgs/data/icons/dot-cursor/default.nix
@@ -0,0 +1,30 @@
+{ lib
+, stdenv
+, fetchzip
+}:
+
+stdenv.mkDerivation rec {
+  pname = "dot-cursor";
+  version = "1.4";
+  variant = "r";
+
+  src = fetchzip {
+    url = "https://github.com/id-ekaagr/dot-r-cursor/releases/download/r/dot-${variant}-${version}.tar.gz";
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

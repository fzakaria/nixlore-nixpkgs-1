From: "Alesya Huzik" <public@aguzik.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnome-monitor-config: init at unstable-2023-09-26
Date: Wed, 21 Feb 2024 14:44:38 +0000
Message-ID: <290444.patch.054bec14dbee@nixpkgs.nixlore.dev>
In-Reply-To: <290444@nixpkgs.nixlore.dev>
References: <290444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290444/commits/054bec14dbeec5e41f7903caba835f3e9bdf296e
X-GitHub-Login: alesya-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gn/gnome-monitor-config/package.nix       | 41 +++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/gn/gnome-monitor-config/package.nix

diff --git a/pkgs/by-name/gn/gnome-monitor-config/package.nix b/pkgs/by-name/gn/gnome-monitor-config/package.nix
new file mode 100644
index 000000000000..2e537e857859
--- /dev/null
+++ b/pkgs/by-name/gn/gnome-monitor-config/package.nix
@@ -0,0 +1,41 @@
+{ stdenv
+, lib
+, fetchFromGitHub
+, meson
+, ninja
+, pkg-config
+, cairo
+}:
+
+stdenv.mkDerivation rec {
+  pname = "gnome-monitor-config";
+  version = "unstable-2023-09-26";
+
+  src = fetchFromGitHub {
+    owner = "jadahl";
+    repo = "gnome-monitor-config";
+    rev = "04b854e6411cd9ca75582c108aea63ae3c202f0e";
+    hash = "sha256-uVWhQ5SCyadDkeOd+pY2cYZAQ0ZvWMlgndcr1ZIEf50=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+  ];
+
+  buildInputs = [ cairo ];
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp src/gnome-monitor-config $out/bin/
+  '';
+
+  meta = with lib; {
+    description = "CLI tool to configure monitors in gnome";
+    homepage = "https://github.com/jadahl/gnome-monitor-config";
+    license = licenses.gpl2;
+    maintainers = with maintainers; [ ahuzik ];
+    platforms = platforms.linux;
+  };
+}

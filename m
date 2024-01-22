From: "sunder" <evenquantity@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ddcci-plasmoid: init at 0.1.10
Date: Mon, 22 Jan 2024 21:21:42 +0000
Message-ID: <283006.patch.cc5e49d66c8e@nixpkgs.nixlore.dev>
In-Reply-To: <283006@nixpkgs.nixlore.dev>
References: <283006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283006/commits/cc5e49d66c8ea5dae35c84b30a3c3ee00fa68945
X-GitHub-Login: sund3RRR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dd/ddcci-plasmoid/package.nix | 41 ++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/dd/ddcci-plasmoid/package.nix

diff --git a/pkgs/by-name/dd/ddcci-plasmoid/package.nix b/pkgs/by-name/dd/ddcci-plasmoid/package.nix
new file mode 100644
index 000000000000..5f90ef69f9cc
--- /dev/null
+++ b/pkgs/by-name/dd/ddcci-plasmoid/package.nix
@@ -0,0 +1,41 @@
+{ lib
+, stdenvNoCC
+, fetchFromGitHub
+, callPackage
+, python3Packages
+}:
+
+stdenvNoCC.mkDerivation rec {
+  pname = "ddcci-plasmoid";
+  version = "0.1.10-kf6";
+
+  src = fetchFromGitHub {
+    owner = "davidhi7";
+    repo = "ddcci-plasmoid";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-/UTIflcUyPHMQ2CQG0d2R0MaKuXYmlvnYnLNQ+nMWvw=";
+  };
+
+  postPatch = ''
+    substituteInPlace plasmoid/contents/config/main.xml \
+      --replace "<default>python3 -m ddcci_plasmoid_backend</default>" \
+                "<default>${python3Packages.ddcci-plasmoid-backend}/bin/ddcci_plasmoid_backend</default>"
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/plasma/plasmoids/de.davidhi.ddcci-brightness
+    cp -r ./plasmoid/* $out/share/plasma/plasmoids/de.davidhi.ddcci-brightness/
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "KDE Plasma Widget for external monitor brightness adjustment using ddcutil";
+    homepage = "https://github.com/davidhi7/ddcci-plasmoid";
+    license = licenses.mit;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ sund3RRR ];
+  };
+}

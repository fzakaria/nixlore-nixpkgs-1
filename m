From: "Callum Dunster" <cdunster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] wps-fonts: add new font package for WPS Office
Date: Sat, 06 Apr 2024 08:30:23 +0000
Message-ID: <302040.patch.321235a97346@nixpkgs.nixlore.dev>
In-Reply-To: <302040@nixpkgs.nixlore.dev>
References: <302040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302040/commits/321235a97346a59a3ccd222c2d848123362a6f5e
X-GitHub-Login: cdunster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wp/wps-fonts/package.nix | 43 +++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/wp/wps-fonts/package.nix

diff --git a/pkgs/by-name/wp/wps-fonts/package.nix b/pkgs/by-name/wp/wps-fonts/package.nix
new file mode 100644
index 000000000000..f6fceac41a46
--- /dev/null
+++ b/pkgs/by-name/wp/wps-fonts/package.nix
@@ -0,0 +1,43 @@
+{ lib
+, stdenvNoCC
+, fetchFromGitHub
+}:
+
+stdenvNoCC.mkDerivation rec {
+  pname = "wps-fonts";
+  version = "2017-08-16";
+
+  src = fetchFromGitHub {
+    owner = "dv-anomaly";
+    repo = "wps-fonts";
+    rev = "b3e935355afcfb5240bac5a99707ffecc35772a2";
+    hash = "sha256-oRVREnE3qsk4gl1W0yFC11bHr+cmuOJe9Ah+0Csplq8=";
+  };
+
+
+  installPhase = ''
+    FONT_PATH="$out/share/fonts/wps-fonts"
+    echo -e "\nFonts will be installed in: "$FONT_PATH
+
+    if [ ! -d "$FONT_PATH" ]; then
+      echo "Creating Font Directory..."
+      mkdir -p $FONT_PATH
+    fi
+
+    echo "Installing Fonts..."
+    cp *.ttf $FONT_PATH
+    cp *.TTF $FONT_PATH
+
+    echo "Fixing Permissions..."
+    chmod 644 $FONT_PATH/*
+
+    echo "Installation Finished."
+  '';
+
+  meta = {
+    homepage = "https://github.com/dv-anomaly/wps-fonts";
+    description = "Fonts required by WPS Office";
+    maintainers = with lib.maintainers; [ cdunster ];
+  };
+}
+

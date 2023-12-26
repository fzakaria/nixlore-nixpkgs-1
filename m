From: "Darragh Elliott" <me@delliott.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] candy-icons: init at ada73e9c0597b86bb2b5e32524914e89d9cd2b17
Date: Tue, 26 Dec 2023 13:35:34 +0000
Message-ID: <276918.patch.872f34d723d9@nixpkgs.nixlore.dev>
In-Reply-To: <276918@nixpkgs.nixlore.dev>
References: <276918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276918/commits/872f34d723d9f54242e0b3dd61529f63ff5a76e7
X-GitHub-Login: delliottxyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/candy-icons/package.nix | 55 +++++++++++++++++++++++++
 1 file changed, 55 insertions(+)
 create mode 100644 pkgs/by-name/ca/candy-icons/package.nix

diff --git a/pkgs/by-name/ca/candy-icons/package.nix b/pkgs/by-name/ca/candy-icons/package.nix
new file mode 100644
index 000000000000..60d98a5a744e
--- /dev/null
+++ b/pkgs/by-name/ca/candy-icons/package.nix
@@ -0,0 +1,55 @@
+
+{ lib
+, stdenvNoCC
+, fetchFromGitHub
+, gtk3
+, breeze-icons
+, gnome
+, hicolor-icon-theme
+, gitUpdater
+,
+}:
+stdenvNoCC.mkDerivation rec {
+  pname = "candy-icons";
+  version = "ada73e9c0597b86bb2b5e32524914e89d9cd2b17";
+
+  src = fetchFromGitHub {
+    owner = "EliverLara";
+    repo = pname;
+    rev = version;
+    hash = "sha256-yXjhztUWmXMD+40pw0vnUMslxPiog3ZLrSkxcJgpxsU=";
+  };
+
+  nativeBuildInputs = [ gtk3 ];
+
+  propagatedBuildInputs = [
+    breeze-icons
+    gnome.adwaita-icon-theme
+    hicolor-icon-theme
+  ];
+
+  dontDropIconThemeCache = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/icons/candy-icons
+    cp -a * $out/share/icons/candy-icons
+
+    for theme in $out/share/icons/*; do
+      gtk-update-icon-cache $theme
+    done
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = gitUpdater { };
+
+  meta = with lib; {
+    description = "An icon theme colored with sweet gradients";
+    homepage = "https://github.com/EliverLara/candy-icons";
+    license = licenses.gpl3Only;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ delliottxyz ];
+  };
+}

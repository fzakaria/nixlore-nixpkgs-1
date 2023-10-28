From: "eneoli" <oliver@eneoli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] candy-icons: init at 0.6.9
Date: Sat, 28 Oct 2023 22:03:42 +0000
Message-ID: <264047.patch.3b41326335e8@nixpkgs.nixlore.dev>
In-Reply-To: <264047@nixpkgs.nixlore.dev>
References: <264047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264047/commits/3b41326335e880e1fd8e1860f18209c0f62a08e5
X-GitHub-Login: eneoli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/candy-icons/package.nix | 41 +++++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/ca/candy-icons/package.nix

diff --git a/pkgs/by-name/ca/candy-icons/package.nix b/pkgs/by-name/ca/candy-icons/package.nix
new file mode 100644
index 000000000000..b0a88dbf97a9
--- /dev/null
+++ b/pkgs/by-name/ca/candy-icons/package.nix
@@ -0,0 +1,41 @@
+{ lib
+, stdenvNoCC
+, fetchFromGitHub
+, gtk3
+}:
+
+stdenvNoCC.mkDerivation {
+  pname = "candy-icons";
+  version = "0.6.9";
+
+  nativeBuildInputs = [ gtk3 ];
+
+  src = fetchFromGitHub {
+    owner = "EliverLara";
+    repo = "candy-icons";
+    rev = "1b11884f21712a73489023a8b67015afd9c6695c";
+    hash = "sha256-eZrKMWFM05OIi1zW4lP4dibzDOYdoBj/c9a+89/c2W8=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/icons/candy-icons
+    ls
+    mv * $out/share/icons/candy-icons
+
+    for theme in $out/share/icons/*; do
+      gtk-update-icon-cache --force $theme
+    done
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "An icon theme colored with sweet gradients";
+    homepage = "https://github.com/EliverLara/candy-icons";
+    license = with licenses; [ gpl3Only ];
+    maintainers = with maintainers; [ eneoli ];
+    platforms = platforms.all;
+  };
+}

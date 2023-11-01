From: "Mikolaj Bajtkiewicz" <mikolaj.bajtkiewicz@tutanota.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] buuf-icon-theme: init at 3.45
Date: Wed, 01 Nov 2023 19:01:34 +0000
Message-ID: <264867.patch.072c69cc22f8@nixpkgs.nixlore.dev>
In-Reply-To: <264867@nixpkgs.nixlore.dev>
References: <264867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264867/commits/072c69cc22f8ef22fa2a0655e09933566d671352
X-GitHub-Login: sk4rd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/icons/buuf-icon-theme/default.nix | 28 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/data/icons/buuf-icon-theme/default.nix

diff --git a/pkgs/data/icons/buuf-icon-theme/default.nix b/pkgs/data/icons/buuf-icon-theme/default.nix
new file mode 100644
index 000000000000..4c7ad9ecd03e
--- /dev/null
+++ b/pkgs/data/icons/buuf-icon-theme/default.nix
@@ -0,0 +1,28 @@
+{ lib, stdenvNoCC, fetchzip }:
+
+stdenvNoCC.mkDerivation {
+  pname = "buuf-icon-theme";
+  version = "3.45";
+
+  src = fetchzip {
+    url = "http://buuficontheme.free.fr/buuf3.45.tar.xz";
+    hash = "sha256-TrUHW3W4fMR8esirEenKxV+cxnzjC5U0raPfutear+g=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/icons/
+    cp -r . $out/share/icons/buuf-icon-theme
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "A whimsical and unique icon theme adapted for Gnome";
+    homepage = "http://buuficontheme.free.fr/";
+    platforms = platforms.all;
+    license = licenses.cc-by-nc-sa-25;
+    maintainers = with maintainers; [ sk4rd ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f0fe2f5436b7..6d66b7c3b9de 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -29076,6 +29076,8 @@ with pkgs;
 
   arc-theme = callPackage ../data/themes/arc { };
 
+  buuf-icon-theme = callPackage ../data/icons/buuf-icon-theme { };
+
   arkpandora_ttf = callPackage ../data/fonts/arkpandora { };
 
   aurulent-sans = callPackage ../data/fonts/aurulent-sans { };

From: "Niko Cantero" <97130632+nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] adw-gtk3: migrate to by-name
Date: Tue, 15 Oct 2024 18:24:11 +0000
Message-ID: <348849.patch.6c23a1bf43ff@nixpkgs.nixlore.dev>
In-Reply-To: <348849@nixpkgs.nixlore.dev>
References: <348849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348849/commits/6c23a1bf43ff6609d6918505b89ce097a396f764
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ad/adw-gtk3/package.nix  | 43 +++++++++++++++++++++++++++
 pkgs/data/themes/adw-gtk3/default.nix | 43 ---------------------------
 pkgs/top-level/all-packages.nix       |  2 --
 3 files changed, 43 insertions(+), 45 deletions(-)
 create mode 100644 pkgs/by-name/ad/adw-gtk3/package.nix
 delete mode 100644 pkgs/data/themes/adw-gtk3/default.nix

diff --git a/pkgs/by-name/ad/adw-gtk3/package.nix b/pkgs/by-name/ad/adw-gtk3/package.nix
new file mode 100644
index 000000000000..fd73f1cf4d4d
--- /dev/null
+++ b/pkgs/by-name/ad/adw-gtk3/package.nix
@@ -0,0 +1,43 @@
+{ stdenvNoCC
+, lib
+, fetchFromGitHub
+, nix-update-script
+, meson
+, ninja
+, sassc
+}:
+
+stdenvNoCC.mkDerivation rec {
+  pname = "adw-gtk3";
+  version = "5.3";
+
+  src = fetchFromGitHub {
+    owner = "lassekongo83";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-DpJLX9PJX1Q8dDOx7YOXQzgNECsKp5uGiCVTX6iSlbI=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    sassc
+  ];
+
+  postPatch = ''
+    chmod +x gtk/src/adw-gtk3-dark/gtk-3.0/install-dark-theme.sh
+    patchShebangs gtk/src/adw-gtk3-dark/gtk-3.0/install-dark-theme.sh
+  '';
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = with lib; {
+    description = "Theme from libadwaita ported to GTK-3";
+    homepage = "https://github.com/lassekongo83/adw-gtk3";
+    license = licenses.lgpl21Only;
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ ciferkey ];
+  };
+}
diff --git a/pkgs/data/themes/adw-gtk3/default.nix b/pkgs/data/themes/adw-gtk3/default.nix
deleted file mode 100644
index fd73f1cf4d4d..000000000000
--- a/pkgs/data/themes/adw-gtk3/default.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{ stdenvNoCC
-, lib
-, fetchFromGitHub
-, nix-update-script
-, meson
-, ninja
-, sassc
-}:
-
-stdenvNoCC.mkDerivation rec {
-  pname = "adw-gtk3";
-  version = "5.3";
-
-  src = fetchFromGitHub {
-    owner = "lassekongo83";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-DpJLX9PJX1Q8dDOx7YOXQzgNECsKp5uGiCVTX6iSlbI=";
-  };
-
-  nativeBuildInputs = [
-    meson
-    ninja
-    sassc
-  ];
-
-  postPatch = ''
-    chmod +x gtk/src/adw-gtk3-dark/gtk-3.0/install-dark-theme.sh
-    patchShebangs gtk/src/adw-gtk3-dark/gtk-3.0/install-dark-theme.sh
-  '';
-
-  passthru = {
-    updateScript = nix-update-script { };
-  };
-
-  meta = with lib; {
-    description = "Theme from libadwaita ported to GTK-3";
-    homepage = "https://github.com/lassekongo83/adw-gtk3";
-    license = licenses.lgpl21Only;
-    platforms = platforms.unix;
-    maintainers = with maintainers; [ ciferkey ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 26dc87ee2d9d..ef6660e4eacc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26751,8 +26751,6 @@ with pkgs;
     useQt6 = true;
   };
 
-  adw-gtk3 = callPackage ../data/themes/adw-gtk3 { };
-
   agave = callPackage ../data/fonts/agave { };
 
   aileron = callPackage ../data/fonts/aileron { };

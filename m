From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] gweled: move to pkgs/by-name
Date: Mon, 21 Oct 2024 07:47:39 +0000
Message-ID: <350174.patch.ee6e84481130@nixpkgs.nixlore.dev>
In-Reply-To: <350174@nixpkgs.nixlore.dev>
References: <350174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350174/commits/ee6e844811304df2ce073cf5f690c0c891afbf74
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gw/gweled/package.nix | 35 ++++++++++++++++++++++++++++++
 pkgs/games/gweled/default.nix      | 35 ------------------------------
 pkgs/top-level/all-packages.nix    |  2 --
 3 files changed, 35 insertions(+), 37 deletions(-)
 create mode 100644 pkgs/by-name/gw/gweled/package.nix
 delete mode 100644 pkgs/games/gweled/default.nix

diff --git a/pkgs/by-name/gw/gweled/package.nix b/pkgs/by-name/gw/gweled/package.nix
new file mode 100644
index 000000000000..f76085b77ddf
--- /dev/null
+++ b/pkgs/by-name/gw/gweled/package.nix
@@ -0,0 +1,35 @@
+{ lib, stdenv, fetchbzr, gettext
+, gtk2, wrapGAppsHook3, autoreconfHook, pkg-config
+, libmikmod, librsvg, libcanberra-gtk2, hicolor-icon-theme }:
+
+stdenv.mkDerivation rec {
+  pname = "gweled";
+  version = "unstable-2021-02-11";
+
+  src = fetchbzr {
+    url = "lp:gweled";
+    rev = "108";
+    hash = "sha256-rM4dgbYfSrVqZwi+xzKuEtmtjK3HVvqeutmni1vleLo=";
+  };
+
+  doCheck = false;
+
+  postPatch = ''
+    substituteInPlace configure.ac --replace "AM_GNU_GETTEXT_VERSION([0.19.8])" "AM_GNU_GETTEXT_VERSION([${gettext.version}])"
+  '';
+
+  nativeBuildInputs = [ wrapGAppsHook3 gettext autoreconfHook pkg-config ];
+
+  buildInputs = [ gtk2 libmikmod librsvg hicolor-icon-theme libcanberra-gtk2 ];
+
+  configureFlags = [ "--disable-setgid" ];
+
+  meta = with lib; {
+    description = "Bejeweled clone game";
+    mainProgram = "gweled";
+    homepage = "https://gweled.org";
+    license = licenses.gpl2Plus;
+    platforms = platforms.linux;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/games/gweled/default.nix b/pkgs/games/gweled/default.nix
deleted file mode 100644
index f76085b77ddf..000000000000
--- a/pkgs/games/gweled/default.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{ lib, stdenv, fetchbzr, gettext
-, gtk2, wrapGAppsHook3, autoreconfHook, pkg-config
-, libmikmod, librsvg, libcanberra-gtk2, hicolor-icon-theme }:
-
-stdenv.mkDerivation rec {
-  pname = "gweled";
-  version = "unstable-2021-02-11";
-
-  src = fetchbzr {
-    url = "lp:gweled";
-    rev = "108";
-    hash = "sha256-rM4dgbYfSrVqZwi+xzKuEtmtjK3HVvqeutmni1vleLo=";
-  };
-
-  doCheck = false;
-
-  postPatch = ''
-    substituteInPlace configure.ac --replace "AM_GNU_GETTEXT_VERSION([0.19.8])" "AM_GNU_GETTEXT_VERSION([${gettext.version}])"
-  '';
-
-  nativeBuildInputs = [ wrapGAppsHook3 gettext autoreconfHook pkg-config ];
-
-  buildInputs = [ gtk2 libmikmod librsvg hicolor-icon-theme libcanberra-gtk2 ];
-
-  configureFlags = [ "--disable-setgid" ];
-
-  meta = with lib; {
-    description = "Bejeweled clone game";
-    mainProgram = "gweled";
-    homepage = "https://gweled.org";
-    license = licenses.gpl2Plus;
-    platforms = platforms.linux;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 85dc76a96bfc..00809354c93d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -34685,8 +34685,6 @@ with pkgs;
 
   gtypist = callPackage ../games/gtypist { };
 
-  gweled = callPackage ../games/gweled { };
-
   harmonist = callPackage ../games/harmonist { };
 
   hase = callPackage ../games/hase { };

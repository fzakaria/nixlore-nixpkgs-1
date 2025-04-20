From: "awwpotato" <awwpotato@voidq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] bluefish: move to by-name
Date: Sun, 20 Apr 2025 03:00:10 +0000
Message-ID: <400238.patch.6846f118d835@nixpkgs.nixlore.dev>
In-Reply-To: <400238@nixpkgs.nixlore.dev>
References: <400238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400238/commits/6846f118d8351e21917685dbbb04e478d10d8015
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/editors/bluefish/default.nix | 45 -------------------
 pkgs/by-name/bl/bluefish/package.nix          | 45 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 45 insertions(+), 47 deletions(-)
 delete mode 100644 pkgs/applications/editors/bluefish/default.nix
 create mode 100644 pkgs/by-name/bl/bluefish/package.nix

diff --git a/pkgs/applications/editors/bluefish/default.nix b/pkgs/applications/editors/bluefish/default.nix
deleted file mode 100644
index 8d1f98d190ac..000000000000
--- a/pkgs/applications/editors/bluefish/default.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  wrapGAppsHook3,
-  pkg-config,
-  gtk3,
-  libxml2,
-  enchant,
-  gucharmap,
-  python3,
-  adwaita-icon-theme,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "bluefish";
-  version = "2.2.17";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/bluefish/bluefish-${finalAttrs.version}.tar.bz2";
-    hash = "sha256-Onn2Ql4Uk56hNPlsFCTjqsBb7pWQS+Q0WBiDB4p7clM=";
-  };
-
-  nativeBuildInputs = [
-    pkg-config
-    wrapGAppsHook3
-  ];
-  buildInputs = [
-    adwaita-icon-theme
-    gtk3
-    libxml2
-    enchant
-    gucharmap
-    python3
-  ];
-
-  meta = {
-    description = "Powerful editor targeted towards programmers and webdevelopers";
-    homepage = "https://bluefish.openoffice.nl/";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ vbgl ];
-    platforms = lib.platforms.all;
-    mainProgram = "bluefish";
-  };
-})
diff --git a/pkgs/by-name/bl/bluefish/package.nix b/pkgs/by-name/bl/bluefish/package.nix
new file mode 100644
index 000000000000..8d1f98d190ac
--- /dev/null
+++ b/pkgs/by-name/bl/bluefish/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  wrapGAppsHook3,
+  pkg-config,
+  gtk3,
+  libxml2,
+  enchant,
+  gucharmap,
+  python3,
+  adwaita-icon-theme,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "bluefish";
+  version = "2.2.17";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/bluefish/bluefish-${finalAttrs.version}.tar.bz2";
+    hash = "sha256-Onn2Ql4Uk56hNPlsFCTjqsBb7pWQS+Q0WBiDB4p7clM=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    wrapGAppsHook3
+  ];
+  buildInputs = [
+    adwaita-icon-theme
+    gtk3
+    libxml2
+    enchant
+    gucharmap
+    python3
+  ];
+
+  meta = {
+    description = "Powerful editor targeted towards programmers and webdevelopers";
+    homepage = "https://bluefish.openoffice.nl/";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ vbgl ];
+    platforms = lib.platforms.all;
+    mainProgram = "bluefish";
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cbad45ddcf8f..b1c4132328c6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13816,8 +13816,6 @@ with pkgs;
     inherit (haskellPackages) ghcWithPackages;
   };
 
-  bluefish = callPackage ../applications/editors/bluefish { };
-
   breezy = with python3Packages; toPythonApplication breezy;
 
   cage = callPackage ../applications/window-managers/cage {

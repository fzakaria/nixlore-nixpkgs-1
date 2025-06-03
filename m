From: "rewine" <luhongxu@deepin.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dfilemanager: drop
Date: Tue, 03 Jun 2025 11:57:09 +0000
Message-ID: <413566.patch.a9491cd4ac9c@nixpkgs.nixlore.dev>
In-Reply-To: <413566@nixpkgs.nixlore.dev>
References: <413566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413566/commits/a9491cd4ac9cd2489454dc3674cb1941d758e016
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/df/dfilemanager/package.nix | 42 ------------------------
 pkgs/top-level/aliases.nix               |  1 +
 2 files changed, 1 insertion(+), 42 deletions(-)
 delete mode 100644 pkgs/by-name/df/dfilemanager/package.nix

diff --git a/pkgs/by-name/df/dfilemanager/package.nix b/pkgs/by-name/df/dfilemanager/package.nix
deleted file mode 100644
index 74d65f0ecc16..000000000000
--- a/pkgs/by-name/df/dfilemanager/package.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  libsForQt5,
-  file,
-}:
-
-stdenv.mkDerivation {
-  pname = "dfilemanager";
-  version = "unstable-2021-02-20";
-
-  src = fetchFromGitHub {
-    owner = "probonopd";
-    repo = "dfilemanager";
-    rev = "61179500a92575e05cf9a71d401c388726bfd73d";
-    hash = "sha256-BHd2dZDVxy82vR6PyXIS5M6zBGJ4bQfOhdBCdOww4kc=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    libsForQt5.wrapQtAppsHook
-  ];
-  buildInputs = [
-    libsForQt5.qtbase
-    libsForQt5.qttools
-    libsForQt5.solid
-    file
-  ];
-
-  cmakeFlags = [ "-DQT5BUILD=true" ];
-
-  meta = {
-    homepage = "https://github.com/probonopd/dfilemanager";
-    description = "File manager written in Qt/C++";
-    mainProgram = "dfm";
-    license = lib.licenses.gpl2;
-    platforms = lib.platforms.unix;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 761f9ec1c342..eae74be595b4 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -529,6 +529,7 @@ mapAliases {
 
   demjson = with python3Packages; toPythonApplication demjson; # Added 2022-01-18
   devdash = throw "'devdash' has been removed as the upstream project was archived"; # Added 2025-03-27
+  dfilemanager = throw "'dfilemanager' has been dropped as it was unmaintained"; # Added 2025-06-03
   dgsh = throw "'dgsh' has been removed, as it was broken and unmaintained"; # added 2024-05-09
   dibbler = throw "dibbler was removed because it is not maintained anymore"; # Added 2024-05-14
   dillong = throw "'dillong' has been removed, as upstream is abandoned since 2021-12-13. Use either 'dillo' or 'dillo-plus'. The latter integrates features from dillong."; # Added 2024-10-07

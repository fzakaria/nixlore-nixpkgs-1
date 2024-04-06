From: "Callum Dunster" <cdunster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] amend! wps-fonts: add new font package for WPS Office
Date: Sat, 06 Apr 2024 08:30:31 +0000
Message-ID: <302040.patch.738fe3c1d496@nixpkgs.nixlore.dev>
In-Reply-To: <302040@nixpkgs.nixlore.dev>
References: <302040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302040/commits/738fe3c1d496aa86599b2950377640cb0c84db01
X-GitHub-Login: cdunster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ttf-wps-fonts: add new font package for WPS Office
---
 pkgs/by-name/tt/ttf-wps-fonts/package.nix | 38 +++++++++++++++++++++++
 pkgs/by-name/wp/wps-fonts/package.nix     | 38 -----------------------
 2 files changed, 38 insertions(+), 38 deletions(-)
 create mode 100644 pkgs/by-name/tt/ttf-wps-fonts/package.nix
 delete mode 100644 pkgs/by-name/wp/wps-fonts/package.nix

diff --git a/pkgs/by-name/tt/ttf-wps-fonts/package.nix b/pkgs/by-name/tt/ttf-wps-fonts/package.nix
new file mode 100644
index 000000000000..828f83a57ec1
--- /dev/null
+++ b/pkgs/by-name/tt/ttf-wps-fonts/package.nix
@@ -0,0 +1,38 @@
+{ lib
+, stdenvNoCC
+, fetchFromGitHub
+}:
+
+stdenvNoCC.mkDerivation rec {
+  pname = "ttf-wps-fonts";
+  version = "0-unstable-2017-08-16";
+
+  src = fetchFromGitHub {
+    owner = "dv-anomaly";
+    repo = "ttf-wps-fonts";
+    rev = "b3e935355afcfb5240bac5a99707ffecc35772a2";
+    hash = "sha256-oRVREnE3qsk4gl1W0yFC11bHr+cmuOJe9Ah+0Csplq8=";
+  };
+
+
+  installPhase = ''
+    runHook preInstall
+
+    FONT_PATH="$out/share/fonts/ttf-wps-fonts"
+    mkdir -p $FONT_PATH
+    cp *.ttf $FONT_PATH
+    cp *.TTF $FONT_PATH
+    chmod 644 $FONT_PATH/*
+
+    runHook postInstall
+  '';
+
+  meta = {
+    homepage = "https://github.com/dv-anomaly/ttf-wps-fonts";
+    description = "Fonts required by WPS Office";
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ cdunster ];
+    platforms = lib.platforms.all;
+  };
+}
+
diff --git a/pkgs/by-name/wp/wps-fonts/package.nix b/pkgs/by-name/wp/wps-fonts/package.nix
deleted file mode 100644
index 828f83a57ec1..000000000000
--- a/pkgs/by-name/wp/wps-fonts/package.nix
+++ /dev/null
@@ -1,38 +0,0 @@
-{ lib
-, stdenvNoCC
-, fetchFromGitHub
-}:
-
-stdenvNoCC.mkDerivation rec {
-  pname = "ttf-wps-fonts";
-  version = "0-unstable-2017-08-16";
-
-  src = fetchFromGitHub {
-    owner = "dv-anomaly";
-    repo = "ttf-wps-fonts";
-    rev = "b3e935355afcfb5240bac5a99707ffecc35772a2";
-    hash = "sha256-oRVREnE3qsk4gl1W0yFC11bHr+cmuOJe9Ah+0Csplq8=";
-  };
-
-
-  installPhase = ''
-    runHook preInstall
-
-    FONT_PATH="$out/share/fonts/ttf-wps-fonts"
-    mkdir -p $FONT_PATH
-    cp *.ttf $FONT_PATH
-    cp *.TTF $FONT_PATH
-    chmod 644 $FONT_PATH/*
-
-    runHook postInstall
-  '';
-
-  meta = {
-    homepage = "https://github.com/dv-anomaly/ttf-wps-fonts";
-    description = "Fonts required by WPS Office";
-    license = lib.licenses.unfree;
-    maintainers = with lib.maintainers; [ cdunster ];
-    platforms = lib.platforms.all;
-  };
-}
-

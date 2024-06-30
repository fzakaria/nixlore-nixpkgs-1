From: =?utf-8?q?Jos=C3=A9_Romildo?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] marwaita-manjaro: move to pkgs/by-name
Date: Sun, 30 Jun 2024 01:51:00 +0000
Message-ID: <323507.patch.2466347aaea7@nixpkgs.nixlore.dev>
In-Reply-To: <323507@nixpkgs.nixlore.dev>
References: <323507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323507/commits/2466347aaea71d575fe2689d6d5dc6f9654c2f5b
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/marwaita-manjaro/package.nix  | 47 +++++++++++++++++++
 pkgs/data/themes/marwaita-manjaro/default.nix | 47 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 47 insertions(+), 49 deletions(-)
 create mode 100644 pkgs/by-name/ma/marwaita-manjaro/package.nix
 delete mode 100644 pkgs/data/themes/marwaita-manjaro/default.nix

diff --git a/pkgs/by-name/ma/marwaita-manjaro/package.nix b/pkgs/by-name/ma/marwaita-manjaro/package.nix
new file mode 100644
index 000000000000..e00fe5ff2254
--- /dev/null
+++ b/pkgs/by-name/ma/marwaita-manjaro/package.nix
@@ -0,0 +1,47 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, gdk-pixbuf
+, gtk-engine-murrine
+, gtk_engines
+, librsvg
+}:
+
+stdenv.mkDerivation rec {
+  pname = "marwaita-manjaro";
+  version = "17.0";
+
+  src = fetchFromGitHub {
+    owner = "darkomarko42";
+    repo = pname;
+    rev = version;
+    sha256 = "sha256-lNHzO5wxAFL1axLlxefXyJue0Zu6bM53AUNm74IE4y8=";
+  };
+
+  buildInputs = [
+    gdk-pixbuf
+    gtk_engines
+    librsvg
+  ];
+
+  propagatedUserEnvPkgs = [
+    gtk-engine-murrine
+  ];
+
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/share/themes
+    cp -a Marwaita* $out/share/themes
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Manjaro Style (green version) of Marwaita GTK theme";
+    homepage = "https://www.pling.com/p/1351213/";
+    license = licenses.gpl3Only;
+    platforms = platforms.unix;
+    maintainers = [ maintainers.romildo ];
+  };
+}
diff --git a/pkgs/data/themes/marwaita-manjaro/default.nix b/pkgs/data/themes/marwaita-manjaro/default.nix
deleted file mode 100644
index e00fe5ff2254..000000000000
--- a/pkgs/data/themes/marwaita-manjaro/default.nix
+++ /dev/null
@@ -1,47 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, gdk-pixbuf
-, gtk-engine-murrine
-, gtk_engines
-, librsvg
-}:
-
-stdenv.mkDerivation rec {
-  pname = "marwaita-manjaro";
-  version = "17.0";
-
-  src = fetchFromGitHub {
-    owner = "darkomarko42";
-    repo = pname;
-    rev = version;
-    sha256 = "sha256-lNHzO5wxAFL1axLlxefXyJue0Zu6bM53AUNm74IE4y8=";
-  };
-
-  buildInputs = [
-    gdk-pixbuf
-    gtk_engines
-    librsvg
-  ];
-
-  propagatedUserEnvPkgs = [
-    gtk-engine-murrine
-  ];
-
-  dontBuild = true;
-
-  installPhase = ''
-    runHook preInstall
-    mkdir -p $out/share/themes
-    cp -a Marwaita* $out/share/themes
-    runHook postInstall
-  '';
-
-  meta = with lib; {
-    description = "Manjaro Style (green version) of Marwaita GTK theme";
-    homepage = "https://www.pling.com/p/1351213/";
-    license = licenses.gpl3Only;
-    platforms = platforms.unix;
-    maintainers = [ maintainers.romildo ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a5020c42dfb9..70fe443b5312 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -28619,8 +28619,6 @@ with pkgs;
 
   marwaita = callPackage ../data/themes/marwaita { };
 
-  marwaita-manjaro = callPackage ../data/themes/marwaita-manjaro { };
-
   marwaita-peppermint = callPackage ../data/themes/marwaita-peppermint { };
 
   marwaita-pop_os = callPackage ../data/themes/marwaita-pop_os { };

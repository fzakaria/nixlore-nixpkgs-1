From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] animedownloader: Migrate to by-name
Date: Tue, 25 Mar 2025 15:10:27 +0000
Message-ID: <393105.patch.ddf201dc74ec@nixpkgs.nixlore.dev>
In-Reply-To: <393105@nixpkgs.nixlore.dev>
References: <393105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393105/commits/ddf201dc74ec04e3222e13b90088c384c17d836f
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/anime-downloader/default.nix        | 65 -------------------
 .../video/anime-downloader/update.sh          |  8 ---
 pkgs/by-name/an/anime-downloader/package.nix  | 65 +++++++++++++++++++
 pkgs/by-name/an/anime-downloader/update.sh    |  8 +++
 pkgs/top-level/all-packages.nix               |  2 -
 5 files changed, 73 insertions(+), 75 deletions(-)
 delete mode 100644 pkgs/applications/video/anime-downloader/default.nix
 delete mode 100755 pkgs/applications/video/anime-downloader/update.sh
 create mode 100644 pkgs/by-name/an/anime-downloader/package.nix
 create mode 100755 pkgs/by-name/an/anime-downloader/update.sh

diff --git a/pkgs/applications/video/anime-downloader/default.nix b/pkgs/applications/video/anime-downloader/default.nix
deleted file mode 100644
index 4d8c2f932625..000000000000
--- a/pkgs/applications/video/anime-downloader/default.nix
+++ /dev/null
@@ -1,65 +0,0 @@
-{
-  lib,
-  python3,
-  aria2,
-  mpv,
-  nodejs,
-  qt5,
-  fetchFromGitHub,
-}:
-
-python3.pkgs.buildPythonApplication rec {
-  pname = "anime-downloader";
-  version = "5.0.14";
-
-  src = fetchFromGitHub {
-    owner = "anime-dl";
-    repo = "anime-downloader";
-    rev = version;
-    sha256 = "sha256-Uk2mtsSrb8fCD9JCFzvLBzMEB7ViVDrKPSOKy9ALJ6o=";
-  };
-
-  nativeBuildInputs = [ qt5.wrapQtAppsHook ];
-
-  propagatedBuildInputs =
-    [
-      aria2
-      mpv
-      nodejs
-    ]
-    ++ (with python3.pkgs; [
-      beautifulsoup4
-      cfscrape
-      click
-      coloredlogs
-      fuzzywuzzy
-      jsbeautifier
-      pycryptodome
-      pysmartdl
-      pyqt5
-      requests
-      requests-cache
-      selenium
-      tabulate
-    ]);
-
-  preFixup = ''
-    wrapQtApp "$out/bin/anime" --prefix PATH : ${lib.makeBinPath propagatedBuildInputs}
-  '';
-
-  doCheck = false;
-  # FIXME: checks must be disabled because they are lacking the qt env.
-  #        They fail like this, even if built and wrapped with all Qt and runtime dependencies.
-  #        Ref.: https://github.com/NixOS/nixpkgs/blob/634141959076a8ab69ca2cca0f266852256d79ee/pkgs/applications/misc/openlp/lib.nix#L20-L23
-
-  passthru.updateScript = ./update.sh;
-
-  meta = with lib; {
-    homepage = "https://github.com/anime-dl/anime-downloader";
-    description = "Simple but powerful anime downloader and streamer";
-    license = licenses.unlicense;
-    platforms = platforms.linux;
-    maintainers = [ ];
-    mainProgram = "anime";
-  };
-}
diff --git a/pkgs/applications/video/anime-downloader/update.sh b/pkgs/applications/video/anime-downloader/update.sh
deleted file mode 100755
index 292299298ad9..000000000000
--- a/pkgs/applications/video/anime-downloader/update.sh
+++ /dev/null
@@ -1,8 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i bash -p curl jq common-updater-scripts
-
-set -eu -o pipefail
-
-version="$(curl --silent "https://api.github.com/repos/anime-dl/anime-downloader/releases" | jq '.[0].tag_name' --raw-output)"
-
-update-source-version anime-downloader "$version"
diff --git a/pkgs/by-name/an/anime-downloader/package.nix b/pkgs/by-name/an/anime-downloader/package.nix
new file mode 100644
index 000000000000..4d8c2f932625
--- /dev/null
+++ b/pkgs/by-name/an/anime-downloader/package.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  python3,
+  aria2,
+  mpv,
+  nodejs,
+  qt5,
+  fetchFromGitHub,
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "anime-downloader";
+  version = "5.0.14";
+
+  src = fetchFromGitHub {
+    owner = "anime-dl";
+    repo = "anime-downloader";
+    rev = version;
+    sha256 = "sha256-Uk2mtsSrb8fCD9JCFzvLBzMEB7ViVDrKPSOKy9ALJ6o=";
+  };
+
+  nativeBuildInputs = [ qt5.wrapQtAppsHook ];
+
+  propagatedBuildInputs =
+    [
+      aria2
+      mpv
+      nodejs
+    ]
+    ++ (with python3.pkgs; [
+      beautifulsoup4
+      cfscrape
+      click
+      coloredlogs
+      fuzzywuzzy
+      jsbeautifier
+      pycryptodome
+      pysmartdl
+      pyqt5
+      requests
+      requests-cache
+      selenium
+      tabulate
+    ]);
+
+  preFixup = ''
+    wrapQtApp "$out/bin/anime" --prefix PATH : ${lib.makeBinPath propagatedBuildInputs}
+  '';
+
+  doCheck = false;
+  # FIXME: checks must be disabled because they are lacking the qt env.
+  #        They fail like this, even if built and wrapped with all Qt and runtime dependencies.
+  #        Ref.: https://github.com/NixOS/nixpkgs/blob/634141959076a8ab69ca2cca0f266852256d79ee/pkgs/applications/misc/openlp/lib.nix#L20-L23
+
+  passthru.updateScript = ./update.sh;
+
+  meta = with lib; {
+    homepage = "https://github.com/anime-dl/anime-downloader";
+    description = "Simple but powerful anime downloader and streamer";
+    license = licenses.unlicense;
+    platforms = platforms.linux;
+    maintainers = [ ];
+    mainProgram = "anime";
+  };
+}
diff --git a/pkgs/by-name/an/anime-downloader/update.sh b/pkgs/by-name/an/anime-downloader/update.sh
new file mode 100755
index 000000000000..292299298ad9
--- /dev/null
+++ b/pkgs/by-name/an/anime-downloader/update.sh
@@ -0,0 +1,8 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl jq common-updater-scripts
+
+set -eu -o pipefail
+
+version="$(curl --silent "https://api.github.com/repos/anime-dl/anime-downloader/releases" | jq '.[0].tag_name' --raw-output)"
+
+update-source-version anime-downloader "$version"
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 69b69cea9e58..56e303675838 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -222,8 +222,6 @@ with pkgs;
 
   # addDriverRunpath is the preferred package name, as this enables
   # many more scenarios than just opengl now.
-  anime-downloader = callPackage ../applications/video/anime-downloader { };
-
   aocd = with python3Packages; toPythonApplication aocd;
 
   archipelago-minecraft = callPackage ../by-name/ar/archipelago/package.nix { extraPackages = [jdk17]; };

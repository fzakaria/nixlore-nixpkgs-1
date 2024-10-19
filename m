From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ytmdl: 2023.11.26 -> 2024.08.15.1
Date: Sat, 19 Oct 2024 20:34:50 +0000
Message-ID: <349860.patch.225734c1107b@nixpkgs.nixlore.dev>
In-Reply-To: <349860@nixpkgs.nixlore.dev>
References: <349860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349860/commits/225734c1107b589df67161ac2577f0cf13cf98ec
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yt/ytmdl/package.nix | 57 +++++++++++++++++++++++++++++
 pkgs/tools/misc/ytmdl/default.nix | 59 -------------------------------
 pkgs/top-level/all-packages.nix   |  2 --
 3 files changed, 57 insertions(+), 61 deletions(-)
 create mode 100644 pkgs/by-name/yt/ytmdl/package.nix
 delete mode 100644 pkgs/tools/misc/ytmdl/default.nix

diff --git a/pkgs/by-name/yt/ytmdl/package.nix b/pkgs/by-name/yt/ytmdl/package.nix
new file mode 100644
index 000000000000..174bdd387da1
--- /dev/null
+++ b/pkgs/by-name/yt/ytmdl/package.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  yt-dlp,
+  ffmpeg,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "ytmdl";
+  version = "2024.08.15.1";
+
+  src = fetchFromGitHub {
+    owner = "deepjyoti30";
+    repo = "ytmdl";
+    rev = "refs/tags/${version}";
+    hash = "sha256-q3vF7Ghr0EZfBpde4ZxggrEotX/iUK1dKRGr0uGL61Y=";
+  };
+
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace-fail "/etc/bash_completion.d" "share/bash-completion/completions" \
+      --replace-fail "/usr/share/zsh/functions/Completion/Unix" "share/zsh/site-functions"
+  '';
+
+  dependencies = with python3Packages; [
+    beautifulsoup4
+    downloader-cli
+    ffmpeg-python
+    itunespy
+    musicbrainzngs
+    mutagen
+    pydes
+    pysocks
+    pyxdg
+    rich
+    simber
+    spotipy
+    unidecode
+    youtube-search-python
+    yt-dlp
+    ytmusicapi
+  ];
+
+  makeWrapperArgs = [ "--prefix PATH : ${lib.makeBinPath ([ ffmpeg ])}" ];
+
+  # This application has no tests
+  doCheck = false;
+
+  meta = {
+    homepage = "https://github.com/deepjyoti30/ytmdl";
+    description = "YouTube Music Downloader";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.j0hax ];
+    mainProgram = "ytmdl";
+  };
+}
diff --git a/pkgs/tools/misc/ytmdl/default.nix b/pkgs/tools/misc/ytmdl/default.nix
deleted file mode 100644
index 3acaac1b3519..000000000000
--- a/pkgs/tools/misc/ytmdl/default.nix
+++ /dev/null
@@ -1,59 +0,0 @@
-{ lib
-, python3Packages
-, fetchPypi
-, yt-dlp
-, ffmpeg
-}:
-
-python3Packages.buildPythonApplication rec {
-  pname = "ytmdl";
-  version = "2023.11.26";
-
-  src = fetchPypi {
-    inherit pname;
-    version = builtins.replaceStrings [ ".0" ] [ "." ] version;
-    hash = "sha256-Im3rQAs/TYookv6FeGpU6tJxUGBMb6/UW1ZMDg9FW4s=";
-  };
-
-  postPatch = ''
-    substituteInPlace setup.py \
-      --replace "bs4" "beautifulsoup4" \
-      --replace "/etc/bash_completion.d" "share/bash-completion/completions" \
-      --replace "/usr/share/zsh/functions/Completion/Unix" "share/zsh/site-functions"
-    sed -i '/python_requires=/d' setup.py
-  '';
-
-  propagatedBuildInputs = with python3Packages; [
-    ffmpeg-python
-    musicbrainzngs
-    rich
-    simber
-    pydes
-    youtube-search-python
-    unidecode
-    pyxdg
-    downloader-cli
-    beautifulsoup4
-    itunespy
-    mutagen
-    pysocks
-    yt-dlp
-    ytmusicapi
-    spotipy
-  ];
-
-  makeWrapperArgs = [
-    "--prefix" "PATH" ":" (lib.makeBinPath [ ffmpeg ])
-  ];
-
-  # This application has no tests
-  doCheck = false;
-
-  meta = with lib; {
-    homepage = "https://github.com/deepjyoti30/ytmdl";
-    description = "YouTube Music Downloader";
-    license = licenses.mit;
-    maintainers = with maintainers; [ j0hax ];
-    mainProgram = "ytmdl";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 85dc76a96bfc..406af2be1b71 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -33813,8 +33813,6 @@ with pkgs;
 
   ytcc = callPackage ../tools/networking/ytcc { };
 
-  ytmdl = callPackage ../tools/misc/ytmdl { };
-
   yuview = libsForQt5.yuview;
 
   zam-plugins = callPackage ../applications/audio/zam-plugins { };

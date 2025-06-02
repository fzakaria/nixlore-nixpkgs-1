From: "Nicky Mouha" <nmouha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] yt-dlp: fix impersonation with curl-cffi
Date: Mon, 02 Jun 2025 21:58:37 +0000
Message-ID: <413385.patch.16ad31249944@nixpkgs.nixlore.dev>
In-Reply-To: <413385@nixpkgs.nixlore.dev>
References: <413385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413385/commits/16ad31249944d100ea446e00e2adaf0c380d835b
X-GitHub-Login: nmouha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yt/yt-dlp/package.nix | 69 +++++++++++-------------------
 1 file changed, 24 insertions(+), 45 deletions(-)

diff --git a/pkgs/by-name/yt/yt-dlp/package.nix b/pkgs/by-name/yt/yt-dlp/package.nix
index 72e33d2e5b61..8eb081ffc152 100644
--- a/pkgs/by-name/yt/yt-dlp/package.nix
+++ b/pkgs/by-name/yt/yt-dlp/package.nix
@@ -5,12 +5,11 @@
   ffmpeg-headless,
   rtmpdump,
   atomicparsley,
-  pandoc,
-  installShellFiles,
   atomicparsleySupport ? true,
   ffmpegSupport ? true,
   rtmpSupport ? true,
   withAlias ? false, # Provides bin/youtube-dl for backcompat
+  nix-update-script,
   update-python-libraries,
   stdenv,
   fetchurl,
@@ -22,20 +21,18 @@ python3Packages.buildPythonApplication rec {
   # The websites yt-dlp deals with are a very moving target. That means that
   # downloads break constantly. Because of that, updates should always be backported
   # to the latest stable release.
-  version = "2025.7.21";
+  version = "2025.07.21";
   pyproject = true;
 
-  src = fetchPypi {
-    inherit version;
-    pname = "yt_dlp";
-    hash = "sha256-Rvu1Pqsa++GExFtMF+mm66YUvmgOTAneWLeCYp0Nf0M=";
+  src = fetchFromGitHub {
+    owner = "yt-dlp";
+    repo = "yt-dlp";
+    tag = version;
+    hash = "sha256-VNUkCdrzbOwD+iD9BZUQFJlWXRc0tWJAvLnVKNZNPhQ=";
   };
 
-  build-system = with python3Packages; [ hatchling ];
-
-  nativeBuildInputs = [
-    installShellFiles
-    pandoc
+  build-system = with python3Packages; [
+    hatchling
   ];
 
   # expose optional-dependencies, but provide all features
@@ -92,21 +89,6 @@ python3Packages.buildPythonApplication rec {
 
   pythonRelaxDeps = [ "websockets" ];
 
-  preBuild = ''
-    python devscripts/make_lazy_extractors.py
-  '';
-
-  postBuild = ''
-    python devscripts/prepare_manpage.py yt-dlp.1.temp.md
-    pandoc -s -f markdown-smart -t man yt-dlp.1.temp.md -o yt-dlp.1
-    rm yt-dlp.1.temp.md
-
-    mkdir -p completions/{bash,fish,zsh}
-    python devscripts/bash-completion.py completions/bash/yt-dlp
-    python devscripts/zsh-completion.py completions/zsh/_yt-dlp
-    python devscripts/fish-completion.py completions/fish/yt-dlp.fish
-  '';
-
   # Ensure these utilities are available in $PATH:
   # - ffmpeg: post-processing & transcoding support
   # - rtmpdump: download files over RTMP
@@ -123,30 +105,25 @@ python3Packages.buildPythonApplication rec {
       ''--prefix PATH : "${lib.makeBinPath packagesToBinPath}"''
     ];
 
+  setupPyBuildFlags = [
+    "build_lazy_extractors"
+  ];
+
   # Requires network
   doCheck = false;
 
-  postInstall = ''
-    installManPage yt-dlp.1
-
-    installShellCompletion \
-      --bash completions/bash/yt-dlp \
-      --fish completions/fish/yt-dlp.fish \
-      --zsh completions/zsh/_yt-dlp
-
-    install -Dm644 Changelog.md README.md -t "$out/share/doc/yt_dlp"
-  ''
-  + lib.optionalString withAlias ''
+  postInstall = lib.optionalString withAlias ''
     ln -s "$out/bin/yt-dlp" "$out/bin/youtube-dl"
   '';
 
-  passthru.updateScript = nix-update-script { };
+  passthru.updateScript = [
+    update-python-libraries
+    (toString ./.)
+  ];
 
-  meta = {
-    changelog = "https://github.com/yt-dlp/yt-dlp/blob/${version}/Changelog.md";
-    description = "Command-line tool to download videos from YouTube.com and other sites (youtube-dl fork)";
+  meta = with lib; {
     homepage = "https://github.com/yt-dlp/yt-dlp/";
-    license = lib.licenses.unlicense;
+    description = "Command-line tool to download videos from YouTube.com and other sites (youtube-dl fork)";
     longDescription = ''
       yt-dlp is a youtube-dl fork based on the now inactive youtube-dlc.
 
@@ -155,10 +132,12 @@ python3Packages.buildPythonApplication rec {
       youtube-dl is released to the public domain, which means
       you can modify it, redistribute it or use it however you like.
     '';
-    mainProgram = "yt-dlp";
-    maintainers = with lib.maintainers; [
+    changelog = "https://github.com/yt-dlp/yt-dlp/blob/HEAD/Changelog.md";
+    license = licenses.unlicense;
+    maintainers = with maintainers; [
       SuperSandro2000
       donteatoreo
     ];
+    mainProgram = "yt-dlp";
   };
 }

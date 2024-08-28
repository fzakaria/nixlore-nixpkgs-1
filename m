From: "luftmensch-luftmensch" <valentinobocchetti59@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ffmpeg-normalize: move to pkgs/by-name
Date: Wed, 28 Aug 2024 09:04:39 +0000
Message-ID: <337903.patch.b4e7edc982d6@nixpkgs.nixlore.dev>
In-Reply-To: <337903@nixpkgs.nixlore.dev>
References: <337903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337903/commits/b4e7edc982d6375e65511a5e2f2a1f215c8433ec
X-GitHub-Login: luftmensch-luftmensch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/ffmpeg-normalize/default.nix        | 36 -------------------
 pkgs/by-name/ff/ffmpeg-normalize/package.nix  | 36 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 --
 3 files changed, 36 insertions(+), 38 deletions(-)
 delete mode 100644 pkgs/applications/video/ffmpeg-normalize/default.nix
 create mode 100644 pkgs/by-name/ff/ffmpeg-normalize/package.nix

diff --git a/pkgs/applications/video/ffmpeg-normalize/default.nix b/pkgs/applications/video/ffmpeg-normalize/default.nix
deleted file mode 100644
index bcfc78b66e9c..000000000000
--- a/pkgs/applications/video/ffmpeg-normalize/default.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{
-  lib,
-  python3Packages,
-  fetchPypi,
-  ffmpeg,
-}:
-python3Packages.buildPythonApplication rec {
-  pname = "ffmpeg-normalize";
-  version = "1.28.3";
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-8wNPuVRQRQpFK6opgwqdKYMYmAFRqq8p/T5V9kC8QaY=";
-  };
-
-  propagatedBuildInputs = [
-    ffmpeg
-    python3Packages.ffmpeg-progress-yield
-  ];
-  dependencies = with python3Packages; [ colorlog ];
-
-  checkPhase = ''
-    $out/bin/ffmpeg-normalize --help > /dev/null
-  '';
-
-  meta = {
-    description = "Normalize audio via ffmpeg";
-    homepage = "https://github.com/slhck/ffmpeg-normalize";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [
-      luftmensch-luftmensch
-      prusnak
-    ];
-    mainProgram = "ffmpeg-normalize";
-  };
-}
diff --git a/pkgs/by-name/ff/ffmpeg-normalize/package.nix b/pkgs/by-name/ff/ffmpeg-normalize/package.nix
new file mode 100644
index 000000000000..bcfc78b66e9c
--- /dev/null
+++ b/pkgs/by-name/ff/ffmpeg-normalize/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  python3Packages,
+  fetchPypi,
+  ffmpeg,
+}:
+python3Packages.buildPythonApplication rec {
+  pname = "ffmpeg-normalize";
+  version = "1.28.3";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-8wNPuVRQRQpFK6opgwqdKYMYmAFRqq8p/T5V9kC8QaY=";
+  };
+
+  propagatedBuildInputs = [
+    ffmpeg
+    python3Packages.ffmpeg-progress-yield
+  ];
+  dependencies = with python3Packages; [ colorlog ];
+
+  checkPhase = ''
+    $out/bin/ffmpeg-normalize --help > /dev/null
+  '';
+
+  meta = {
+    description = "Normalize audio via ffmpeg";
+    homepage = "https://github.com/slhck/ffmpeg-normalize";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      luftmensch-luftmensch
+      prusnak
+    ];
+    mainProgram = "ffmpeg-normalize";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0189877bdb0b..ed9d4fbf23c9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20001,8 +20001,6 @@ with pkgs;
 
   ffmpegthumbnailer = callPackage ../development/libraries/ffmpegthumbnailer { };
 
-  ffmpeg-normalize = python3Packages.callPackage ../applications/video/ffmpeg-normalize { };
-
   ffms = callPackage ../development/libraries/ffms { };
 
   fftw = callPackage ../development/libraries/fftw { };

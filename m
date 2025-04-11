From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] vivaldi-ffmpeg-codecs: move to /pkgs/by-name
Date: Fri, 11 Apr 2025 21:20:07 +0000
Message-ID: <398013.patch.513dffc134b2@nixpkgs.nixlore.dev>
In-Reply-To: <398013@nixpkgs.nixlore.dev>
References: <398013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398013/commits/513dffc134b2293f68068e15fd0e9bc4c44f448b
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../browsers/vivaldi/ffmpeg-codecs.nix        | 41 -------------------
 .../vi/vivaldi-ffmpeg-codecs/package.nix      | 41 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 --
 3 files changed, 41 insertions(+), 45 deletions(-)
 delete mode 100644 pkgs/applications/networking/browsers/vivaldi/ffmpeg-codecs.nix
 create mode 100644 pkgs/by-name/vi/vivaldi-ffmpeg-codecs/package.nix

diff --git a/pkgs/applications/networking/browsers/vivaldi/ffmpeg-codecs.nix b/pkgs/applications/networking/browsers/vivaldi/ffmpeg-codecs.nix
deleted file mode 100644
index 0872fd859b20..000000000000
--- a/pkgs/applications/networking/browsers/vivaldi/ffmpeg-codecs.nix
+++ /dev/null
@@ -1,41 +0,0 @@
-{
-  squashfsTools,
-  fetchurl,
-  lib,
-  stdenv,
-}:
-
-# This derivation roughly follows the update-ffmpeg script that ships with the official Vivaldi
-# downloads at https://vivaldi.com/download/
-stdenv.mkDerivation rec {
-  pname = "chromium-codecs-ffmpeg-extra";
-  version = "115541";
-
-  src = fetchurl {
-    url = "https://api.snapcraft.io/api/v1/snaps/download/XXzVIXswXKHqlUATPqGCj2w2l7BxosS8_41.snap";
-    hash = "sha256-a1peHhku+OaGvPyChvLdh6/7zT+v8OHNwt60QUq7VvU=";
-  };
-
-  buildInputs = [ squashfsTools ];
-
-  unpackPhase = ''
-    unsquashfs -dest . $src
-  '';
-
-  installPhase = ''
-    install -vD chromium-ffmpeg-${version}/chromium-ffmpeg/libffmpeg.so $out/lib/libffmpeg.so
-  '';
-
-  meta = with lib; {
-    description = "Additional support for proprietary codecs for Vivaldi";
-    homepage = "https://ffmpeg.org/";
-    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
-    license = licenses.lgpl21;
-    maintainers = with maintainers; [
-      betaboon
-      cawilliamson
-      fptje
-    ];
-    platforms = [ "x86_64-linux" ];
-  };
-}
diff --git a/pkgs/by-name/vi/vivaldi-ffmpeg-codecs/package.nix b/pkgs/by-name/vi/vivaldi-ffmpeg-codecs/package.nix
new file mode 100644
index 000000000000..0872fd859b20
--- /dev/null
+++ b/pkgs/by-name/vi/vivaldi-ffmpeg-codecs/package.nix
@@ -0,0 +1,41 @@
+{
+  squashfsTools,
+  fetchurl,
+  lib,
+  stdenv,
+}:
+
+# This derivation roughly follows the update-ffmpeg script that ships with the official Vivaldi
+# downloads at https://vivaldi.com/download/
+stdenv.mkDerivation rec {
+  pname = "chromium-codecs-ffmpeg-extra";
+  version = "115541";
+
+  src = fetchurl {
+    url = "https://api.snapcraft.io/api/v1/snaps/download/XXzVIXswXKHqlUATPqGCj2w2l7BxosS8_41.snap";
+    hash = "sha256-a1peHhku+OaGvPyChvLdh6/7zT+v8OHNwt60QUq7VvU=";
+  };
+
+  buildInputs = [ squashfsTools ];
+
+  unpackPhase = ''
+    unsquashfs -dest . $src
+  '';
+
+  installPhase = ''
+    install -vD chromium-ffmpeg-${version}/chromium-ffmpeg/libffmpeg.so $out/lib/libffmpeg.so
+  '';
+
+  meta = with lib; {
+    description = "Additional support for proprietary codecs for Vivaldi";
+    homepage = "https://ffmpeg.org/";
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+    license = licenses.lgpl21;
+    maintainers = with maintainers; [
+      betaboon
+      cawilliamson
+      fptje
+    ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3ed4554f61ac..5cd6ba016b09 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15714,10 +15714,6 @@ with pkgs;
 
   vivaldi = callPackage ../applications/networking/browsers/vivaldi { };
 
-  vivaldi-ffmpeg-codecs =
-    callPackage ../applications/networking/browsers/vivaldi/ffmpeg-codecs.nix
-      { };
-
   openrazer-daemon = python3Packages.toPythonApplication python3Packages.openrazer-daemon;
 
   orpie = callPackage ../applications/misc/orpie {

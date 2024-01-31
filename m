From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] flutter/update: add .in extensions to Nix expression template files
Date: Wed, 31 Jan 2024 20:22:29 +0000
Message-ID: <285353.patch.6dc3672c15b6@nixpkgs.nixlore.dev>
In-Reply-To: <285353@nixpkgs.nixlore.dev>
References: <285353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285353/commits/6dc3672c15b6022112b6e511605f0da45c8a8965
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use autotools inspired extensions (as syntax sort of matches) to make
clear that these are not Nix expressions yet and don't necessarily parse
or evaluate.
---
 .../flutter/update/get-artifact-hashes.nix    | 48 -------------------
 .../flutter/update/get-artifact-hashes.nix.in | 48 +++++++++++++++++++
 .../flutter/update/get-dart-hashes.nix        | 26 ----------
 .../flutter/update/get-dart-hashes.nix.in     | 26 ++++++++++
 .../compilers/flutter/update/get-flutter.nix  |  7 ---
 .../flutter/update/get-flutter.nix.in         |  7 +++
 .../flutter/update/get-pubspec-lock.nix       | 30 ------------
 .../flutter/update/get-pubspec-lock.nix.in    | 30 ++++++++++++
 .../compilers/flutter/update/update.py        |  2 +-
 9 files changed, 112 insertions(+), 112 deletions(-)
 delete mode 100644 pkgs/development/compilers/flutter/update/get-artifact-hashes.nix
 create mode 100644 pkgs/development/compilers/flutter/update/get-artifact-hashes.nix.in
 delete mode 100644 pkgs/development/compilers/flutter/update/get-dart-hashes.nix
 create mode 100644 pkgs/development/compilers/flutter/update/get-dart-hashes.nix.in
 delete mode 100644 pkgs/development/compilers/flutter/update/get-flutter.nix
 create mode 100644 pkgs/development/compilers/flutter/update/get-flutter.nix.in
 delete mode 100644 pkgs/development/compilers/flutter/update/get-pubspec-lock.nix
 create mode 100644 pkgs/development/compilers/flutter/update/get-pubspec-lock.nix.in

diff --git a/pkgs/development/compilers/flutter/update/get-artifact-hashes.nix b/pkgs/development/compilers/flutter/update/get-artifact-hashes.nix
deleted file mode 100644
index 89343a323165..000000000000
--- a/pkgs/development/compilers/flutter/update/get-artifact-hashes.nix
+++ /dev/null
@@ -1,48 +0,0 @@
-{ callPackage
-, flutterPackages
-, lib
-, symlinkJoin
-,
-}:
-let
-  nixpkgsRoot = "@nixpkgs_root@";
-  flutterCompactVersion = "@flutter_compact_version@";
-
-  flutterPlatforms = [
-    "android"
-    "ios"
-    "web"
-    "linux"
-    "windows"
-    "macos"
-    "fuchsia"
-    "universal"
-  ];
-  systemPlatforms = [
-    "x86_64-linux"
-    "aarch64-linux"
-    "x86_64-darwin"
-  ];
-
-  derivations =
-    lib.foldl'
-      (
-        acc: flutterPlatform:
-          acc
-          ++ (map
-            (systemPlatform:
-              callPackage "${nixpkgsRoot}/pkgs/development/compilers/flutter/artifacts/fetch-artifacts.nix" {
-                flutter = flutterPackages."v${flutterCompactVersion}";
-                inherit flutterPlatform;
-                inherit systemPlatform;
-                hash = "";
-              })
-            systemPlatforms)
-      ) [ ]
-      flutterPlatforms;
-in
-symlinkJoin {
-  name = "evaluate-derivations";
-  paths = derivations;
-}
-
diff --git a/pkgs/development/compilers/flutter/update/get-artifact-hashes.nix.in b/pkgs/development/compilers/flutter/update/get-artifact-hashes.nix.in
new file mode 100644
index 000000000000..89343a323165
--- /dev/null
+++ b/pkgs/development/compilers/flutter/update/get-artifact-hashes.nix.in
@@ -0,0 +1,48 @@
+{ callPackage
+, flutterPackages
+, lib
+, symlinkJoin
+,
+}:
+let
+  nixpkgsRoot = "@nixpkgs_root@";
+  flutterCompactVersion = "@flutter_compact_version@";
+
+  flutterPlatforms = [
+    "android"
+    "ios"
+    "web"
+    "linux"
+    "windows"
+    "macos"
+    "fuchsia"
+    "universal"
+  ];
+  systemPlatforms = [
+    "x86_64-linux"
+    "aarch64-linux"
+    "x86_64-darwin"
+  ];
+
+  derivations =
+    lib.foldl'
+      (
+        acc: flutterPlatform:
+          acc
+          ++ (map
+            (systemPlatform:
+              callPackage "${nixpkgsRoot}/pkgs/development/compilers/flutter/artifacts/fetch-artifacts.nix" {
+                flutter = flutterPackages."v${flutterCompactVersion}";
+                inherit flutterPlatform;
+                inherit systemPlatform;
+                hash = "";
+              })
+            systemPlatforms)
+      ) [ ]
+      flutterPlatforms;
+in
+symlinkJoin {
+  name = "evaluate-derivations";
+  paths = derivations;
+}
+
diff --git a/pkgs/development/compilers/flutter/update/get-dart-hashes.nix b/pkgs/development/compilers/flutter/update/get-dart-hashes.nix
deleted file mode 100644
index 4122110bccaa..000000000000
--- a/pkgs/development/compilers/flutter/update/get-dart-hashes.nix
+++ /dev/null
@@ -1,26 +0,0 @@
-let
-  dartVersion = "@dart_version@";
-  platform = "@platform@";
-in
-{
-  x86_64-linux = { fetchzip }:
-    fetchzip {
-      url = "https://storage.googleapis.com/dart-archive/channels/stable/release/${dartVersion}/sdk/dartsdk-linux-x64-release.zip";
-      sha256 = "";
-    };
-  aarch64-linux = { fetchzip }:
-    fetchzip {
-      url = "https://storage.googleapis.com/dart-archive/channels/stable/release/${dartVersion}/sdk/dartsdk-linux-arm64-release.zip";
-      sha256 = "";
-    };
-  x86_64-darwin = { fetchzip }:
-    fetchzip {
-      url = "https://storage.googleapis.com/dart-archive/channels/stable/release/${dartVersion}/sdk/dartsdk-macos-x64-release.zip";
-      sha256 = "";
-    };
-  aarch64-darwin = { fetchzip }:
-    fetchzip {
-      url = "https://storage.googleapis.com/dart-archive/channels/stable/release/${dartVersion}/sdk/dartsdk-macos-arm64-release.zip";
-      sha256 = "";
-    };
-}.${platform}
diff --git a/pkgs/development/compilers/flutter/update/get-dart-hashes.nix.in b/pkgs/development/compilers/flutter/update/get-dart-hashes.nix.in
new file mode 100644
index 000000000000..4122110bccaa
--- /dev/null
+++ b/pkgs/development/compilers/flutter/update/get-dart-hashes.nix.in
@@ -0,0 +1,26 @@
+let
+  dartVersion = "@dart_version@";
+  platform = "@platform@";
+in
+{
+  x86_64-linux = { fetchzip }:
+    fetchzip {
+      url = "https://storage.googleapis.com/dart-archive/channels/stable/release/${dartVersion}/sdk/dartsdk-linux-x64-release.zip";
+      sha256 = "";
+    };
+  aarch64-linux = { fetchzip }:
+    fetchzip {
+      url = "https://storage.googleapis.com/dart-archive/channels/stable/release/${dartVersion}/sdk/dartsdk-linux-arm64-release.zip";
+      sha256 = "";
+    };
+  x86_64-darwin = { fetchzip }:
+    fetchzip {
+      url = "https://storage.googleapis.com/dart-archive/channels/stable/release/${dartVersion}/sdk/dartsdk-macos-x64-release.zip";
+      sha256 = "";
+    };
+  aarch64-darwin = { fetchzip }:
+    fetchzip {
+      url = "https://storage.googleapis.com/dart-archive/channels/stable/release/${dartVersion}/sdk/dartsdk-macos-arm64-release.zip";
+      sha256 = "";
+    };
+}.${platform}
diff --git a/pkgs/development/compilers/flutter/update/get-flutter.nix b/pkgs/development/compilers/flutter/update/get-flutter.nix
deleted file mode 100644
index 81680797229b..000000000000
--- a/pkgs/development/compilers/flutter/update/get-flutter.nix
+++ /dev/null
@@ -1,7 +0,0 @@
-{ fetchFromGitHub }:
-fetchFromGitHub {
-  owner = "flutter";
-  repo = "flutter";
-  rev = "@flutter_version@";
-  hash = "@hash@";
-}
diff --git a/pkgs/development/compilers/flutter/update/get-flutter.nix.in b/pkgs/development/compilers/flutter/update/get-flutter.nix.in
new file mode 100644
index 000000000000..81680797229b
--- /dev/null
+++ b/pkgs/development/compilers/flutter/update/get-flutter.nix.in
@@ -0,0 +1,7 @@
+{ fetchFromGitHub }:
+fetchFromGitHub {
+  owner = "flutter";
+  repo = "flutter";
+  rev = "@flutter_version@";
+  hash = "@hash@";
+}
diff --git a/pkgs/development/compilers/flutter/update/get-pubspec-lock.nix b/pkgs/development/compilers/flutter/update/get-pubspec-lock.nix
deleted file mode 100644
index ff72046bcecb..000000000000
--- a/pkgs/development/compilers/flutter/update/get-pubspec-lock.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{ flutterPackages
-, stdenv
-, cacert
-,
-}:
-let
-  flutterCompactVersion = "@flutter_compact_version@";
-  inherit (flutterPackages."v${flutterCompactVersion}") dart;
-in
-stdenv.mkDerivation {
-  name = "pubspec-lock";
-  src = @flutter_src@;
-
-  nativeBuildInputs = [ dart ];
-
-  outputHashAlgo = "sha256";
-  outputHashMode = "recursive";
-  outputHash = "@hash@";
-
-  buildPhase = ''
-    cd ./packages/flutter_tools
-
-    export HOME="$(mktemp -d)"
-    dart --root-certs-file=${cacert}/etc/ssl/certs/ca-bundle.crt pub get -v
-  '';
-
-  installPhase = ''
-    cp -r ./pubspec.lock $out
-  '';
-}
diff --git a/pkgs/development/compilers/flutter/update/get-pubspec-lock.nix.in b/pkgs/development/compilers/flutter/update/get-pubspec-lock.nix.in
new file mode 100644
index 000000000000..ff72046bcecb
--- /dev/null
+++ b/pkgs/development/compilers/flutter/update/get-pubspec-lock.nix.in
@@ -0,0 +1,30 @@
+{ flutterPackages
+, stdenv
+, cacert
+,
+}:
+let
+  flutterCompactVersion = "@flutter_compact_version@";
+  inherit (flutterPackages."v${flutterCompactVersion}") dart;
+in
+stdenv.mkDerivation {
+  name = "pubspec-lock";
+  src = @flutter_src@;
+
+  nativeBuildInputs = [ dart ];
+
+  outputHashAlgo = "sha256";
+  outputHashMode = "recursive";
+  outputHash = "@hash@";
+
+  buildPhase = ''
+    cd ./packages/flutter_tools
+
+    export HOME="$(mktemp -d)"
+    dart --root-certs-file=${cacert}/etc/ssl/certs/ca-bundle.crt pub get -v
+  '';
+
+  installPhase = ''
+    cp -r ./pubspec.lock $out
+  '';
+}
diff --git a/pkgs/development/compilers/flutter/update/update.py b/pkgs/development/compilers/flutter/update/update.py
index c622487cf9dc..618fae5468e5 100755
--- a/pkgs/development/compilers/flutter/update/update.py
+++ b/pkgs/development/compilers/flutter/update/update.py
@@ -23,7 +23,7 @@ NIXPKGS_ROOT = subprocess.Popen(['git',
 
 
 def load_code(name, **kwargs):
-    with open(f"{NIXPKGS_ROOT}/pkgs/development/compilers/flutter/update/{name}", 'r') as f:
+    with open(f"{NIXPKGS_ROOT}/pkgs/development/compilers/flutter/update/{name}.in", 'r') as f:
         code = f.read()
 
     for (key, value) in kwargs.items():

From: "hacker1024" <hacker1024@users.sourceforge.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/34] flutter: Use JIT snapshot for flutter_tools
Date: Sun, 22 Oct 2023 18:48:41 +0000
Message-ID: <262789.patch.5f6d29a70aaf@nixpkgs.nixlore.dev>
In-Reply-To: <262789@nixpkgs.nixlore.dev>
References: <262789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262789/commits/5f6d29a70aafa0b16a23ae207cc31a4c15b99557
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/flutter/flutter-tools.nix       | 20 ++++++++++++++++++-
 1 file changed, 19 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/flutter/flutter-tools.nix b/pkgs/development/compilers/flutter/flutter-tools.nix
index 156cbf75588a..23864cd0f245 100644
--- a/pkgs/development/compilers/flutter/flutter-tools.nix
+++ b/pkgs/development/compilers/flutter/flutter-tools.nix
@@ -1,4 +1,6 @@
 { buildDartApplication
+, git
+, which
 , dart
 , version
 , flutterSrc
@@ -11,7 +13,12 @@
 buildDartApplication.override { inherit dart; } rec {
   pname = "flutter-tools";
   inherit version;
-  dartOutputType = "kernel";
+
+  # The SDK normally uses a JIT snapshot, so we do as well.
+  # Previously, we used a kernel snapshot - but this was found to cause
+  # extremely strange behaviour at runtime (observed in `flutter precache`),
+  # where certain functions would not execute properly.
+  dartOutputType = "jit-snapshot";
 
   src = flutterSrc;
   sourceRoot = "source/packages/flutter_tools";
@@ -24,6 +31,17 @@ buildDartApplication.override { inherit dart; } rec {
 
   dartEntryPoints."flutter_tools.snapshot" = "bin/flutter_tools.dart";
 
+  # When the JIT snapshot is being built, the application needs to run.
+  # It attempts to generate configuration files, and relies on a few external
+  # tools.
+  nativeBuildInputs = [ git which ];
+  preConfigure = ''
+    export HOME=.
+    export FLUTTER_ROOT="$NIX_BUILD_TOP/source"
+    mkdir -p "$FLUTTER_ROOT/bin/cache"
+    ln -s '${dart}' "$FLUTTER_ROOT/bin/cache/dart-sdk"
+  '';
+
   # The Dart wrapper launchers are useless for the Flutter tool - it is designed
   # to be launched from a snapshot by the SDK.
   postInstall = ''

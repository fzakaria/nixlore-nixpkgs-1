From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rcu: Fix startup
Date: Sat, 18 Jan 2025 18:10:27 +0000
Message-ID: <374856.patch.fed713870976@nixpkgs.nixlore.dev>
In-Reply-To: <374856@nixpkgs.nixlore.dev>
References: <374856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374856/commits/fed713870976bc39c52933bef0d0f680c2d4204e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a90d31f28ef5b7c1b3fb2dea6014b32c6c59ee3e)
---
 pkgs/by-name/rc/rcu/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/rc/rcu/package.nix b/pkgs/by-name/rc/rcu/package.nix
index 25838bba9940..5fb9220ede66 100644
--- a/pkgs/by-name/rc/rcu/package.nix
+++ b/pkgs/by-name/rc/rcu/package.nix
@@ -9,6 +9,7 @@
   desktopToDarwinBundle,
   libsForQt5,
   makeDesktopItem,
+  protobuf,
   python3Packages,
   system-config-printer,
 }:
@@ -43,11 +44,16 @@ python3Packages.buildPythonApplication rec {
 
     substituteInPlace package_support/gnulinux/50-remarkable.rules \
       --replace-fail 'GROUP="yourgroup"' 'GROUP="users"'
+
+    # This must match the protobuf version imported at runtime, regenerate it
+    rm src/model/update_metadata_pb2.py
+    protoc --proto_path src/model src/model/update_metadata.proto --python_out=src/model
   '';
 
   nativeBuildInputs =
     [
       copyDesktopItems
+      protobuf
       libsForQt5.wrapQtAppsHook
     ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
@@ -66,7 +72,7 @@ python3Packages.buildPythonApplication rec {
     pdfminer-six
     pikepdf
     pillow
-    protobuf
+    python3Packages.protobuf # otherwise it picks up protobuf from function args
     pyside2
   ];
 

From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] opcua-commander: fix build on darwin
Date: Mon, 17 Feb 2025 05:35:45 +0000
Message-ID: <382748.patch.36b8d8a8c5f1@nixpkgs.nixlore.dev>
In-Reply-To: <382748@nixpkgs.nixlore.dev>
References: <382748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382748/commits/36b8d8a8c5f13bf2d19f4042c3a6300bacc593a5
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opcua-commander/package.nix | 22 +++++++++++++++++----
 1 file changed, 18 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/op/opcua-commander/package.nix b/pkgs/by-name/op/opcua-commander/package.nix
index 31f00279f875..6b7e3703c1f2 100644
--- a/pkgs/by-name/op/opcua-commander/package.nix
+++ b/pkgs/by-name/op/opcua-commander/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildNpmPackage,
   fetchFromGitHub,
   typescript,
@@ -25,10 +26,23 @@ buildNpmPackage rec {
     makeWrapper
   ];
 
-  postPatch = ''
-    substituteInPlace package.json \
-      --replace-warn "npx -y esbuild" "esbuild"
-  '';
+  postPatch =
+    let
+      esbuildPrefix = lib.concatStringsSep " " (
+        [
+          "esbuild"
+        ]
+        ++ lib.optionals stdenv.hostPlatform.isDarwin [
+          # Workaround for 'No loader is configured for ".node" files: node_modules/fsevents/fsevents.node'
+          # esbuild issue is https://github.com/evanw/esbuild/issues/1051
+          "--external:fsevents"
+        ]
+      );
+    in
+    ''
+      substituteInPlace package.json \
+        --replace-fail 'npx -y esbuild' '${esbuildPrefix}'
+    '';
 
   # We need to add `nodejs` to PATH for `opcua-commander` to properly work
   # when connected to an OPC-UA server.

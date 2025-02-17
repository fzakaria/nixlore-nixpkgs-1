From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] opcua-commander: prefer optionalString to construct CLI arguments
Date: Mon, 17 Feb 2025 05:35:46 +0000
Message-ID: <382748.patch.8dd144f63d1e@nixpkgs.nixlore.dev>
In-Reply-To: <382748@nixpkgs.nixlore.dev>
References: <382748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382748/commits/8dd144f63d1e9f7c5141378c4ab02a7e6e3406f6
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/382748#discussion_r1958311936

Co-authored-by: Sandro Jäckel <sandro.jaeckel@gmail.com>
Co-authored-by: Kenichi Kamiya <kachick1@gmail.com>
---
 pkgs/by-name/op/opcua-commander/package.nix | 15 +++++----------
 1 file changed, 5 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/op/opcua-commander/package.nix b/pkgs/by-name/op/opcua-commander/package.nix
index 6b7e3703c1f2..ac137b7fe184 100644
--- a/pkgs/by-name/op/opcua-commander/package.nix
+++ b/pkgs/by-name/op/opcua-commander/package.nix
@@ -28,16 +28,11 @@ buildNpmPackage rec {
 
   postPatch =
     let
-      esbuildPrefix = lib.concatStringsSep " " (
-        [
-          "esbuild"
-        ]
-        ++ lib.optionals stdenv.hostPlatform.isDarwin [
-          # Workaround for 'No loader is configured for ".node" files: node_modules/fsevents/fsevents.node'
-          # esbuild issue is https://github.com/evanw/esbuild/issues/1051
-          "--external:fsevents"
-        ]
-      );
+      esbuildPrefix =
+        "esbuild"
+        # Workaround for 'No loader is configured for ".node" files: node_modules/fsevents/fsevents.node'
+        # esbuild issue is https://github.com/evanw/esbuild/issues/1051
+        + lib.optionalString stdenv.hostPlatform.isDarwin " --external:fsevents";
     in
     ''
       substituteInPlace package.json \

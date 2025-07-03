From: "William Vandervalk" <git@williamvandervalk.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] backrest: add openssh and rclone using wrapper
Date: Thu, 03 Jul 2025 21:20:12 +0000
Message-ID: <422221.patch.9bad3693ae0e@nixpkgs.nixlore.dev>
In-Reply-To: <422221@nixpkgs.nixlore.dev>
References: <422221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422221/commits/9bad3693ae0ef6476c3c9addda7491980a7da318
X-GitHub-Login: interdependence
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/backrest/package.nix | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ba/backrest/package.nix b/pkgs/by-name/ba/backrest/package.nix
index 73472f3d62b0..1632535d4182 100644
--- a/pkgs/by-name/ba/backrest/package.nix
+++ b/pkgs/by-name/ba/backrest/package.nix
@@ -3,8 +3,11 @@
   fetchFromGitHub,
   gzip,
   lib,
+  makeBinaryWrapper,
   nodejs,
+  openssh,
   pnpm_9,
+  rclone,
   restic,
   stdenv,
   util-linux,
@@ -55,7 +58,10 @@ buildGoModule {
 
   vendorHash = "sha256-AINnBkP+e9C/f/C3t6NK+6PYSVB4NON0C71S6SwUXbE=";
 
-  nativeBuildInputs = [ gzip ];
+  nativeBuildInputs = [
+    gzip
+    makeBinaryWrapper
+  ];
 
   preBuild = ''
     mkdir -p ./webui/dist
@@ -87,6 +93,15 @@ buildGoModule {
     export HOME=$(pwd)
   '';
 
+  postInstall = ''
+    wrapProgram $out/bin/backrest --prefix PATH : ${
+      lib.makeBinPath [
+        openssh
+        rclone
+      ]
+    }
+  '';
+
   meta = {
     description = "Web UI and orchestrator for restic backup";
     homepage = "https://github.com/garethgeorge/backrest";

From: "Greizgh" <greizgh@ephax.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alps: 1 -> 1.3.1
Date: Sat, 12 Dec 2026 16:02:23 +0000
Message-ID: <601410.patch.7330248cd591@nixpkgs.nixlore.dev>
In-Reply-To: <601410@nixpkgs.nixlore.dev>
References: <601410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601410/commits/7330248cd591dd2246b89f25928ab98b9e7bdabf
X-GitHub-Login: greizgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

v1 tag doesn't exist upstream anymore
---
 pkgs/by-name/al/alps/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/al/alps/package.nix b/pkgs/by-name/al/alps/package.nix
index 5506537156bb..8239d66a53ad 100644
--- a/pkgs/by-name/al/alps/package.nix
+++ b/pkgs/by-name/al/alps/package.nix
@@ -9,14 +9,14 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "alps";
-  version = "1";
+  version = "1.3.1";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "migadu";
     repo = "alps";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-uzr0N50qKpIoOr7YFfuhnJ/CTaMvcP7TZujM5YpklMs=";
+    hash = "sha256-g5ErChOZnwFGFPuSVVjp8feOg7gwljt3Aq5lXPmSSGE=";
   };
 
   postPatch = ''
@@ -28,7 +28,7 @@ buildGoModule (finalAttrs: {
     cp -r ${finalAttrs.passthru.frontend} frontend/dist
   '';
 
-  vendorHash = "sha256-Nm9TC0j/PSraO1AtxUJmFQWdhdLzeLP0CXY0FZZ6pV8=";
+  vendorHash = "sha256-vsqTMmk9ErLHa0JoiowOtKDjoGMHV3OJnVEE5FQzaAI=";
 
   subPackages = [ "cmd/alps" ];
 
@@ -51,7 +51,7 @@ buildGoModule (finalAttrs: {
       inherit (finalAttrs) version src;
       sourceRoot = "${finalAttrs'.src.name}/frontend";
 
-      npmDepsHash = "sha256-gR9leLQSPo/qBNf6Yy1b2klawwuhKIvofCSPYkHOJKk=";
+      npmDepsHash = "sha256-UybfjBDE0+QKwvLOclGuasSKN9ZOcpmMaCCoGfVw1dw=";
 
       postPatch = ''
         rm -r dist

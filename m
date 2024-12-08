From: "nikolaizombie1" <fabio.matos999@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] gamut-cli: init at v0.9.0
Date: Sun, 08 Dec 2024 16:45:13 +0000
Message-ID: <363281.patch.223bcc0c24fc@nixpkgs.nixlore.dev>
In-Reply-To: <363281@nixpkgs.nixlore.dev>
References: <363281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363281/commits/223bcc0c24fc5d5542991ec83f9fda7d8848efb0
X-GitHub-Login: nikolaizombie1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/gamut-cli/package.nix | 24 +++++++++++-------------
 1 file changed, 11 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/ga/gamut-cli/package.nix b/pkgs/by-name/ga/gamut-cli/package.nix
index 5fe7b04a1764..91a3d9b8718e 100644
--- a/pkgs/by-name/ga/gamut-cli/package.nix
+++ b/pkgs/by-name/ga/gamut-cli/package.nix
@@ -1,10 +1,9 @@
 {
   buildGoModule,
   fetchFromGitHub,
-  lib
+  lib,
 }:
-{
-  pet = buildGoModule rec {
+  buildGoModule rec {
     pname = "gamut-cli";
     version = "0.9.0";
 
@@ -17,18 +16,17 @@
 
     vendorHash = "sha256-2KtQpzgz6xTupbejkm95OVxnamZmBwanPmzUkjzkB+o=";
 
-    meta = {
+    meta = with lib; {
       description = "A command line interface for the gamut library made by muesli.";
       homepage = "https://github.com/nikolaizombie1/gamut-cli/tree/main";
       license = lib.licenses.gpl3;
       maintainers = [
-      {
-        name = "Fabio J. Matos Nieves";
-        email = "fabio.matos999@gmail.com";
-        githubId = "70602908";
-        github = "nikolaizombie1";
-      }
-    ];
+        {
+          name = "Fabio J. Matos Nieves";
+          email = "fabio.matos999@gmail.com";
+          githubId = "70602908";
+          github = "nikolaizombie1";
+        }
+      ];
     };
-  };
-}
+  }

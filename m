From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gifski: fix version
Date: Wed, 29 Nov 2023 08:17:27 +0000
Message-ID: <270855.patch.664a52500b2b@nixpkgs.nixlore.dev>
In-Reply-To: <270855@nixpkgs.nixlore.dev>
References: <270855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270855/commits/664a52500b2b42249d98de0e7762a16e6f76f05a
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 419a57cc60fd609991fce5faad7ccbe4c5517c1b)
---
 pkgs/tools/graphics/gifski/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/graphics/gifski/default.nix b/pkgs/tools/graphics/gifski/default.nix
index 295760905442..312388a9742f 100644
--- a/pkgs/tools/graphics/gifski/default.nix
+++ b/pkgs/tools/graphics/gifski/default.nix
@@ -7,12 +7,13 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "gifski";
-  version = "1.31.1";
+  version = "1.13.1";
 
   src = fetchFromGitHub {
     owner = "ImageOptim";
     repo = "gifski";
-    rev = version;
+    # rev = version;
+    rev = "1.31.1"; # upstream tagged incorrectly
     hash = "sha256-JzQReCX1AfFhbVbSPOIAKAVvNoddrWFHaJ1AxlsIPA0=";
   };
 

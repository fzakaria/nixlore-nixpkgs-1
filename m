From: "Marie Ramlow" <me@nycode.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] appium-inspector: restrict platforms to linux
Date: Fri, 21 Mar 2025 11:12:35 +0000
Message-ID: <391819.patch.3ad757495a14@nixpkgs.nixlore.dev>
In-Reply-To: <391819@nixpkgs.nixlore.dev>
References: <391819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391819/commits/3ad757495a14c036769a1c1e6fd1caeb07191726
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

electron.meta.platforms evals to different values depending on which
system you eval for. This confuses hydra so we stop doing that since
this package only builds for linux anyways.
---
 pkgs/by-name/ap/appium-inspector/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ap/appium-inspector/package.nix b/pkgs/by-name/ap/appium-inspector/package.nix
index be6e9548447b..ad157375150f 100644
--- a/pkgs/by-name/ap/appium-inspector/package.nix
+++ b/pkgs/by-name/ap/appium-inspector/package.nix
@@ -82,6 +82,6 @@ buildNpmPackage {
     license = lib.licenses.asl20;
     mainProgram = "appium-inspector";
     maintainers = with lib.maintainers; [ marie ];
-    inherit (electron.meta) platforms;
+    platforms = lib.platforms.linux;
   };
 }

From: "Marie Ramlow" <me@nycode.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] appium-inspector: restrict platforms to linux
Date: Thu, 15 May 2025 08:44:51 +0000
Message-ID: <407296.patch.fbfd871d9cba@nixpkgs.nixlore.dev>
In-Reply-To: <407296@nixpkgs.nixlore.dev>
References: <407296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407296/commits/fbfd871d9cba1bad9d15f2344f4e950b9f883368
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

electron.meta.platforms evals to different values depending on which
system you eval for. This confuses hydra so we stop doing that since
this package only builds for linux anyways.

(cherry picked from commit 3ad757495a14c036769a1c1e6fd1caeb07191726)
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

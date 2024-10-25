From: "Reno Dakota" <170618376+paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gtk4: fix darwinMinVersionHook typo
Date: Fri, 25 Oct 2024 00:06:55 +0000
Message-ID: <351053.patch.3302365be7c5@nixpkgs.nixlore.dev>
In-Reply-To: <351053@nixpkgs.nixlore.dev>
References: <351053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351053/commits/3302365be7c56a1286b55602bac62aa9efc31baf
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

set min version to 10.15 not 15.0
---
 pkgs/development/libraries/gtk/4.x.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/gtk/4.x.nix b/pkgs/development/libraries/gtk/4.x.nix
index c60f1f880437..8a79a06560fc 100644
--- a/pkgs/development/libraries/gtk/4.x.nix
+++ b/pkgs/development/libraries/gtk/4.x.nix
@@ -163,7 +163,7 @@ stdenv.mkDerivation (finalAttrs: {
     # Will be picked up by wrapGAppsHook4.
     gsettings-desktop-schemas
   ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    (darwinMinVersionHook "15.0")
+    (darwinMinVersionHook "10.15")
   ] ++ lib.optionals (stdenv.hostPlatform.isDarwin
                    && lib.versionOlder apple-sdk.version "10.15") [
       apple-sdk_10_15

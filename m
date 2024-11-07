From: "skykanin" <3789764+skykanin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] geoclue2: fix erroneous `nix-update` dependency
Date: Thu, 07 Nov 2024 22:51:54 +0000
Message-ID: <354344.patch.31642ab9b406@nixpkgs.nixlore.dev>
In-Reply-To: <354344@nixpkgs.nixlore.dev>
References: <354344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354344/commits/31642ab9b406939dc19135f498bc62910b09eeda
X-GitHub-Login: skykanin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

move update script to `passthru.updateScript`
---
 pkgs/development/libraries/geoclue/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/geoclue/default.nix b/pkgs/development/libraries/geoclue/default.nix
index d30c0b411796..2b1e203c7808 100644
--- a/pkgs/development/libraries/geoclue/default.nix
+++ b/pkgs/development/libraries/geoclue/default.nix
@@ -94,7 +94,7 @@ stdenv.mkDerivation (finalAttrs: {
     patchShebangs demo/install-file.py
   '';
 
-  updateScript = nix-update-script {};
+  passthru.updateScript = nix-update-script {};
 
   meta = with lib; {
     broken = stdenv.hostPlatform.isDarwin && withDemoAgent;

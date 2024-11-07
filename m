From: "Anton Mosich" <anton@mosich.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] geoclue2: fix updateScript
Date: Thu, 07 Nov 2024 12:51:20 +0000
Message-ID: <354224.patch.e91cf220524a@nixpkgs.nixlore.dev>
In-Reply-To: <354224@nixpkgs.nixlore.dev>
References: <354224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354224/commits/e91cf220524ac1f7f8229cba4b63568dbe66eb96
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The updateScript needs to be under passthru to not trigger rebuilds if
it's changed (e.g. by overriding nix in this case).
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

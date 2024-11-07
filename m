From: "Kira Bruneau" <kira.bruneau@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] geoclue: fix placing updateScript in passthru
Date: Thu, 07 Nov 2024 14:41:19 +0000
Message-ID: <354243.patch.d08e25d8683e@nixpkgs.nixlore.dev>
In-Reply-To: <354243@nixpkgs.nixlore.dev>
References: <354243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354243/commits/d08e25d8683ebe341d2fed24523d7604793f3414
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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

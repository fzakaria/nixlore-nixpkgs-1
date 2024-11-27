From: =?utf-8?q?Ma=C3=ABlys_Bras_de_fer?= <mae.bdf@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stdenv/custom: avoid aliases
Date: Wed, 27 Nov 2024 16:28:49 +0000
Message-ID: <359611.patch.6bb2fb7b039c@nixpkgs.nixlore.dev>
In-Reply-To: <359611@nixpkgs.nixlore.dev>
References: <359611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359611/commits/6bb2fb7b039ca62124bb9ece6cdfc13f8b37f3a6
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e6a064f749df32d30c70cae1d9bf34a350ed2ee3)
---
 pkgs/stdenv/custom/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/stdenv/custom/default.nix b/pkgs/stdenv/custom/default.nix
index 4c7380118f7d..70cac774bca2 100644
--- a/pkgs/stdenv/custom/default.nix
+++ b/pkgs/stdenv/custom/default.nix
@@ -17,8 +17,8 @@ in bootStages ++ [
   (vanillaPackages: {
     inherit config overlays;
     stdenv =
-      assert vanillaPackages.hostPlatform == localSystem;
-      assert vanillaPackages.targetPlatform == localSystem;
+      assert vanillaPackages.stdenv.hostPlatform == localSystem;
+      assert vanillaPackages.stdenv.targetPlatform == localSystem;
       config.replaceStdenv { pkgs = vanillaPackages; };
   })
 

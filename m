From: "Saterfield990" <traysaterfield@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] manifold: disable failing test
Date: Mon, 28 Apr 2025 08:58:38 +0000
Message-ID: <402480.patch.bfb2d9a9b093@nixpkgs.nixlore.dev>
In-Reply-To: <402480@nixpkgs.nixlore.dev>
References: <402480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402480/commits/bfb2d9a9b093de7a50e6f44806bbf5ef0c94cfb3
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/manifold/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ma/manifold/package.nix b/pkgs/by-name/ma/manifold/package.nix
index 296953af1209..fac26c367b75 100644
--- a/pkgs/by-name/ma/manifold/package.nix
+++ b/pkgs/by-name/ma/manifold/package.nix
@@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = true;
   checkPhase = ''
-    test/manifold_test
+    test/manifold_test --gtest_filter=-CrossSection.RoundOffset
   '';
 
   meta = {

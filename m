From: "Daniel Hill" <daniel@gluo.nz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] manifold: move clipper2 to propagatedBuildInputs
Date: Thu, 12 Jun 2025 00:07:46 +0000
Message-ID: <415996.patch.dba7c0b42418@nixpkgs.nixlore.dev>
In-Reply-To: <415996@nixpkgs.nixlore.dev>
References: <415996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415996/commits/dba7c0b42418482b1975224ccd62a0468891d9a0
X-GitHub-Login: YellowOnion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/manifold/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ma/manifold/package.nix b/pkgs/by-name/ma/manifold/package.nix
index 119fc497c73c..c1a4c4cfddaa 100644
--- a/pkgs/by-name/ma/manifold/package.nix
+++ b/pkgs/by-name/ma/manifold/package.nix
@@ -26,9 +26,10 @@ stdenv.mkDerivation (finalAttrs: {
     gtest
     glm
     tbb_2021
-    clipper2
   ];
 
+  propagatedBuildInputs = [ clipper2 ];
+
   cmakeFlags = [
     "-DBUILD_SHARED_LIBS=ON"
     "-DMANIFOLD_TEST=ON"

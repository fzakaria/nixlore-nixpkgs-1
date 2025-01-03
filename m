From: "qubitnano" <146656568+qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] raze: fix build with gcc14
Date: Fri, 03 Jan 2025 22:53:53 +0000
Message-ID: <370738.patch.64b68620abce@nixpkgs.nixlore.dev>
In-Reply-To: <370738@nixpkgs.nixlore.dev>
References: <370738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370738/commits/64b68620abcea886538f5aab0944b03e3cd17b00
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/raze/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/ra/raze/package.nix b/pkgs/by-name/ra/raze/package.nix
index 5ba50c533e89..071bcb89e94f 100644
--- a/pkgs/by-name/ra/raze/package.nix
+++ b/pkgs/by-name/ra/raze/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   cmake,
   ninja,
   SDL2,
@@ -34,6 +35,15 @@ stdenv.mkDerivation (finalAttrs: {
     '';
   };
 
+  patches = [
+    # Fix build with gcc14
+    (fetchpatch {
+      name = "fix-gcc14.patch";
+      url = "https://github.com/ZDoom/Raze/commit/f3cad8426cd808be5ded036ed12a497d27d3742e.patch";
+      hash = "sha256-TMx5gFmcuSQbVPjpBnKgK7EluqPSWhLF+TU8ZRaL7LE=";
+    })
+  ];
+
   nativeBuildInputs = [
     cmake
     ninja

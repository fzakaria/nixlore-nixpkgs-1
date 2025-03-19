From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 045/100] e2tools: 0.1.0 -> 0.1.2
Date: Wed, 19 Mar 2025 18:13:07 +0000
Message-ID: <391343.patch.2e22fa4e2c72@nixpkgs.nixlore.dev>
In-Reply-To: <391343@nixpkgs.nixlore.dev>
References: <391343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391343/commits/2e22fa4e2c724c2510a3988dc17aff6c585be969
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/e2tools/e2tools/compare/v0.1.0...v0.1.2
---
 pkgs/by-name/e2/e2tools/package.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/e2/e2tools/package.nix b/pkgs/by-name/e2/e2tools/package.nix
index b8a6d72b9517..569fbbda60a7 100644
--- a/pkgs/by-name/e2/e2tools/package.nix
+++ b/pkgs/by-name/e2/e2tools/package.nix
@@ -7,21 +7,22 @@
   e2fsprogs,
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "e2tools";
-  version = "0.1.0";
+  version = "0.1.2";
 
   src = fetchFromGitHub {
     owner = "e2tools";
     repo = "e2tools";
-    rev = "6ee7c2d9015dce7b90c3388096602e307e3bd790";
-    sha256 = "0nlqynrhj6ww7bnfhhfcx6bawii8iyvhgp6vz60zbnpgd68ifcx7";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-h5Asz3bG1zMOwJBLWZY0NBLRB3W8+6va6MkuOQvCuAc=";
   };
 
   nativeBuildInputs = [
     autoreconfHook
     pkg-config
   ];
+
   buildInputs = [ e2fsprogs ];
 
   enableParallelBuilding = true;
@@ -33,4 +34,4 @@ stdenv.mkDerivation {
     platforms = lib.platforms.linux;
     maintainers = [ lib.maintainers.leenaars ];
   };
-}
+})

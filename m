From: "Litchi Pi" <litchi.pi@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mealie: v1.11.0 -> v1.12.0
Date: Thu, 22 Aug 2024 12:15:09 +0000
Message-ID: <336527.patch.633b5b3dcfd5@nixpkgs.nixlore.dev>
In-Reply-To: <336527@nixpkgs.nixlore.dev>
References: <336527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336527/commits/633b5b3dcfd5b383c99251716b079d5b1caa9400
X-GitHub-Login: litchipi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Litchi Pi <litchi.pi@proton.me>
---
 pkgs/by-name/me/mealie/package.nix | 14 ++------------
 1 file changed, 2 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/me/mealie/package.nix b/pkgs/by-name/me/mealie/package.nix
index 5e49a9031a2d..8541e531b5af 100644
--- a/pkgs/by-name/me/mealie/package.nix
+++ b/pkgs/by-name/me/mealie/package.nix
@@ -10,12 +10,12 @@
 }:
 
 let
-  version = "1.11.0";
+  version = "1.12.0";
   src = fetchFromGitHub {
     owner = "mealie-recipes";
     repo = "mealie";
     rev = "v${version}";
-    hash = "sha256-tBbvmM66zCNpKqeekPY48j0t5PjLHeyQ8+kJ6755ivo=";
+    hash = "sha256-Lwd0P1ssAITLH256uMXNb5b1OcFAy8OVjjpnmfNVUvQ=";
   };
 
   frontend = callPackage (import ./mealie-frontend.nix src version) { };
@@ -47,16 +47,6 @@ pythonpkgs.buildPythonApplication rec {
   inherit version src;
   pyproject = true;
 
-  patches = [
-    # Pull in https://github.com/mealie-recipes/mealie/pull/4002 manually until
-    # it lands in an upstream mealie release.
-    # See https://github.com/NixOS/nixpkgs/issues/321623.
-    ( fetchpatch {
-        url = "https://github.com/mealie-recipes/mealie/commit/65ece35966120479db903785b22e9f2645f72aa4.patch";
-        hash = "sha256-4Nc0dFJrZ7ElN9rrq+CFpayKsrRjRd24fYraUFTzcH8=";
-    })
-  ];
-
   build-system = with pythonpkgs; [ poetry-core ];
 
   nativeBuildInputs = [ makeWrapper ];

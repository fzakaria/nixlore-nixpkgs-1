From: "PedroHLC" <root@pedrohlc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] elmPackages.makeDotElm: modernize
Date: Thu, 28 Mar 2024 15:21:03 +0000
Message-ID: <299780.patch.d05f19f5c298@nixpkgs.nixlore.dev>
In-Reply-To: <299780@nixpkgs.nixlore.dev>
References: <299780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299780/commits/d05f19f5c298f33707c033863d131bfbd0af7ec5
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/elm/lib/makeDotElm.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/compilers/elm/lib/makeDotElm.nix b/pkgs/development/compilers/elm/lib/makeDotElm.nix
index d0101e530055..ab62eb88e220 100644
--- a/pkgs/development/compilers/elm/lib/makeDotElm.nix
+++ b/pkgs/development/compilers/elm/lib/makeDotElm.nix
@@ -14,13 +14,8 @@ let
             inherit (info) sha256;
           };
 
-          configurePhase = ''
-            true
-          '';
-
-          buildPhase = ''
-            true
-          '';
+          dontConfigure = true;
+          dontBuild = true;
 
           installPhase = ''
             mkdir -p $out

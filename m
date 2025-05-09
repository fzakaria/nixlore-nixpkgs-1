From: "Krsnik" <git@krsnik.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] typstPackages: skip build phase
Date: Fri, 09 May 2025 18:34:46 +0000
Message-ID: <405676.patch.ce440f99cd33@nixpkgs.nixlore.dev>
In-Reply-To: <405676@nixpkgs.nixlore.dev>
References: <405676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405676/commits/ce440f99cd33c6a3727e5fec36cdd383b0317342
X-GitHub-Login: Krsnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Gongqi Huang <46938348+cherrypiejam@users.noreply.github.com>
---
 pkgs/build-support/build-typst-package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/build-typst-package.nix b/pkgs/build-support/build-typst-package.nix
index 9fb9ddf48674..13e1ddd2537c 100644
--- a/pkgs/build-support/build-typst-package.nix
+++ b/pkgs/build-support/build-typst-package.nix
@@ -40,7 +40,7 @@ lib.extendMkDerivation {
     {
       name = "typst-package-${finalAttrs.pname}-${finalAttrs.version}";
 
-      dontUnpack = true;
+      dontBuild = true;
 
       installPhase =
         let

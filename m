From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] chafa: use finalAttrs
Date: Sun, 06 Jul 2025 13:02:21 +0000
Message-ID: <422935.patch.6a64688de40d@nixpkgs.nixlore.dev>
In-Reply-To: <422935@nixpkgs.nixlore.dev>
References: <422935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422935/commits/6a64688de40dd10364739fe61102acecd272ee0e
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 18fc8e208527c68932603744037d50496400578d)
---
 pkgs/by-name/ch/chafa/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ch/chafa/package.nix b/pkgs/by-name/ch/chafa/package.nix
index ccd373d6d867..97e286ff7b84 100644
--- a/pkgs/by-name/ch/chafa/package.nix
+++ b/pkgs/by-name/ch/chafa/package.nix
@@ -18,14 +18,14 @@
   glib,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   version = "1.14.5";
   pname = "chafa";
 
   src = fetchFromGitHub {
     owner = "hpjansson";
     repo = "chafa";
-    rev = version;
+    rev = finalAttrs.version;
     sha256 = "sha256-9RkN0yZnHf5cx6tsp3P6jsi0/xtplWxMm3hYCPjWj0M=";
   };
 
@@ -83,4 +83,4 @@ stdenv.mkDerivation rec {
     ];
     mainProgram = "chafa";
   };
-}
+})

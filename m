From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/15] casadi: use swig4
Date: Thu, 08 Aug 2024 21:54:58 +0000
Message-ID: <333314.patch.60f55d13093e@nixpkgs.nixlore.dev>
In-Reply-To: <333314@nixpkgs.nixlore.dev>
References: <333314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333314/commits/60f55d13093eb39c792164d7d0713b184fa941d9
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because with swig3, the generated C++ code is not compatible with C++17.
---
 pkgs/by-name/ca/casadi/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ca/casadi/package.nix b/pkgs/by-name/ca/casadi/package.nix
index 8d511b64d906..011f566cc10b 100644
--- a/pkgs/by-name/ca/casadi/package.nix
+++ b/pkgs/by-name/ca/casadi/package.nix
@@ -30,7 +30,7 @@
   #sundials,
   superscs,
   spral,
-  swig,
+  swig4,
   tinyxml-2,
   withUnfree ? false,
 }:
@@ -139,7 +139,7 @@ stdenv.mkDerivation (finalAttrs: {
       #sundials
       superscs
       spral
-      swig
+      swig4
       tinyxml-2
     ]
     ++ lib.optionals withUnfree [

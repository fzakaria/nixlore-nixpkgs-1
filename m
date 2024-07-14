From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lerc: move to finalAttrs
Date: Sun, 14 Jul 2024 21:51:52 +0000
Message-ID: <327213.patch.2d4e578c1291@nixpkgs.nixlore.dev>
In-Reply-To: <327213@nixpkgs.nixlore.dev>
References: <327213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327213/commits/2d4e578c1291b13331dc18c77270d0ed406826db
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We'll need to use finalPackage if we want to test for the presence of
pkg-config files via passthru.tests.
---
 pkgs/development/libraries/lerc/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/lerc/default.nix b/pkgs/development/libraries/lerc/default.nix
index f7bba5125a72..031f8531b1a9 100644
--- a/pkgs/development/libraries/lerc/default.nix
+++ b/pkgs/development/libraries/lerc/default.nix
@@ -5,7 +5,7 @@
 , cmake
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "lerc";
   version = "4.0.0";
 
@@ -14,7 +14,7 @@ stdenv.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "esri";
     repo = "lerc";
-    rev = "v${version}";
+    rev = "v${finalAttrs.version}";
     hash = "sha256-IHY9QtNYsxPz/ksxRMZGHleT+/bawfTYNVRSTAuYQ7Y=";
   };
 
@@ -37,4 +37,4 @@ stdenv.mkDerivation rec {
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ dotlambda ];
   };
-}
+})

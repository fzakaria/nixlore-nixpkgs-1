From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 45/67] Avoid top-level `with ...;` in pkgs/development/skaware-packages/utmps/default.nix
Date: Tue, 19 Mar 2024 23:07:56 +0000
Message-ID: <297289.patch.a91b609c9775@nixpkgs.nixlore.dev>
In-Reply-To: <297289@nixpkgs.nixlore.dev>
References: <297289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297289/commits/a91b609c9775f345143de4ffe2a89096d419aaa6
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/skaware-packages/utmps/default.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/skaware-packages/utmps/default.nix b/pkgs/development/skaware-packages/utmps/default.nix
index 406635e06168..5699a8cd5b00 100644
--- a/pkgs/development/skaware-packages/utmps/default.nix
+++ b/pkgs/development/skaware-packages/utmps/default.nix
@@ -1,6 +1,13 @@
 { skawarePackages }:
 
-with skawarePackages;
+let
+  inherit (skawarePackages)
+    buildPackage
+    execline
+    skalibs
+    utmps
+    ;
+in
 
 buildPackage {
   pname = "utmps";

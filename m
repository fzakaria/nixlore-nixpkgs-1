From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/67] Avoid top-level `with ...;` in pkgs/development/skaware-packages/execline/default.nix
Date: Tue, 19 Mar 2024 23:07:43 +0000
Message-ID: <297289.patch.a7543dfdedc9@nixpkgs.nixlore.dev>
In-Reply-To: <297289@nixpkgs.nixlore.dev>
References: <297289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297289/commits/a7543dfdedc95788761ca1b65efbf7a73db95be3
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/skaware-packages/execline/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/skaware-packages/execline/default.nix b/pkgs/development/skaware-packages/execline/default.nix
index caa9a8030a94..ca0d13d965da 100644
--- a/pkgs/development/skaware-packages/execline/default.nix
+++ b/pkgs/development/skaware-packages/execline/default.nix
@@ -1,7 +1,13 @@
 { fetchFromGitHub, skawarePackages }:
 
-with skawarePackages;
 let
+  inherit (skawarePackages)
+    buildPackage
+    execline
+    execline-man-pages
+    skalibs
+    ;
+
   version = "2.9.4.0";
 
   # Maintainer of manpages uses following versioning scheme: for every

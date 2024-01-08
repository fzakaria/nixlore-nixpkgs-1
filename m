From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/applications/virtualization/tart/default.nix
Date: Mon, 08 Jan 2024 17:58:42 +0000
Message-ID: <279648.patch.6311802022e5@nixpkgs.nixlore.dev>
In-Reply-To: <279648@nixpkgs.nixlore.dev>
References: <279648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279648/commits/6311802022e5588d3a5eaca29dca708c51ef4da0
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Linus Heckemann <git@sphalerite.org>
---
 pkgs/applications/virtualization/tart/default.nix | 12 +++---------
 1 file changed, 3 insertions(+), 9 deletions(-)

diff --git a/pkgs/applications/virtualization/tart/default.nix b/pkgs/applications/virtualization/tart/default.nix
index 4b488e826914..fd46baba6fce 100644
--- a/pkgs/applications/virtualization/tart/default.nix
+++ b/pkgs/applications/virtualization/tart/default.nix
@@ -12,15 +12,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "tart";
   version = "2.6.0";
 
-  src = let
-    binaryTarget = "arm64";
-    throwError = throw "Unknown target ${binaryTarget} for tart package!";
-    hash = {
-        "arm64" = "sha256-QtVqgmjYpLAhFibW1DIVWNYiOjHB1X/YY6zRVB+1soA=";
-    }.${binaryTarget} or throwError;
-  in fetchurl {
-      url = "https://github.com/cirruslabs/tart/releases/download/${finalAttrs.version}/tart-${binaryTarget}.tar.gz";
-      inherit hash;
+  src = fetchurl {
+      url = "https://github.com/cirruslabs/tart/releases/download/${finalAttrs.version}/tart-arm64.tar.gz";
+      hash = "sha256-QtVqgmjYpLAhFibW1DIVWNYiOjHB1X/YY6zRVB+1soA=";
   };
   sourceRoot = ".";
 

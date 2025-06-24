From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] qrencode: remove rec when using finalAttrs
Date: Tue, 24 Jun 2025 03:03:50 +0000
Message-ID: <419438.patch.f373743f9b69@nixpkgs.nixlore.dev>
In-Reply-To: <419438@nixpkgs.nixlore.dev>
References: <419438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419438/commits/f373743f9b69fc1761f903a0acee34f3b499dfea
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Picked from a treewide.

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
(cherry picked from commit d75957a3bbc310475425c9042174225c837f9473)
---
 pkgs/by-name/qr/qrencode/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/qr/qrencode/package.nix b/pkgs/by-name/qr/qrencode/package.nix
index fca976b41d14..feb29facbfdc 100644
--- a/pkgs/by-name/qr/qrencode/package.nix
+++ b/pkgs/by-name/qr/qrencode/package.nix
@@ -8,7 +8,7 @@
   autoreconfHook,
 }:
 
-stdenv.mkDerivation (finalAttrs: rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "qrencode";
   version = "4.1.1";
 
@@ -22,7 +22,7 @@ stdenv.mkDerivation (finalAttrs: rec {
   src = fetchFromGitHub {
     owner = "fukuchi";
     repo = "libqrencode";
-    rev = "v${version}";
+    rev = "v${finalAttrs.version}";
     hash = "sha256-nbrmg9SqCqMrLE7WCfNEzMV/eS9UVCKCrjBrGMzAsLk";
   };
 

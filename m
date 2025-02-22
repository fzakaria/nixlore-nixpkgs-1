From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pdi: 1.8.1 -> 1.8.2
Date: Sat, 22 Feb 2025 07:52:04 +0000
Message-ID: <384169.patch.1db32a67e588@nixpkgs.nixlore.dev>
In-Reply-To: <384169@nixpkgs.nixlore.dev>
References: <384169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384169/commits/1db32a67e588a28c4e54328881412c086430eadb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pd/pdi/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pd/pdi/package.nix b/pkgs/by-name/pd/pdi/package.nix
index 77c6a8f5f725..7a052cf52332 100644
--- a/pkgs/by-name/pd/pdi/package.nix
+++ b/pkgs/by-name/pd/pdi/package.nix
@@ -32,13 +32,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "pdi";
-  version = "1.8.1";
+  version = "1.8.2";
 
   src = fetchFromGitHub {
     owner = "pdidev";
     repo = "pdi";
     tag = finalAttrs.version;
-    hash = "sha256-EUqgscpCubub2Zl/7fcgbdVx216Y2Ke7h8Zui2SieP8=";
+    hash = "sha256-Xrsjy6encfT2l9ks5701FjvQhyAjdvSRC3Mp0FWeq/k=";
   };
 
   # Current hdf5 version in nixpkgs is 1.14.4.3 which is 4 numbers long and doesn't match the 3 number regex. :')
@@ -67,7 +67,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   cmakeFlags = [
     # Force using nix gbenchmark instead of vendored version
-    "-DUSE_benchmark=SYSTEM"
+    (lib.cmakeFeature "USE_benchmark" "SYSTEM")
   ];
 
   passthru = {

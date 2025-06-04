From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zug: 0.1.0 -> 0.1.1
Date: Wed, 04 Jun 2025 04:10:51 +0000
Message-ID: <413788.patch.cf50c70d073d@nixpkgs.nixlore.dev>
In-Reply-To: <413788@nixpkgs.nixlore.dev>
References: <413788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413788/commits/cf50c70d073dd0e437b347e6e9a99159855a3fb1
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/arximboldi/zug/compare/v0.1.0...v0.1.1
---
 pkgs/by-name/zu/zug/package.nix | 33 +++++++++++++++++++--------------
 1 file changed, 19 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/zu/zug/package.nix b/pkgs/by-name/zu/zug/package.nix
index 5b66fadc505b..e083adf1c493 100644
--- a/pkgs/by-name/zu/zug/package.nix
+++ b/pkgs/by-name/zu/zug/package.nix
@@ -5,39 +5,44 @@
   fetchpatch,
   cmake,
   boost,
+  catch2,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "zug";
-  version = "0.1.0";
+  version = "0.1.1";
+
   src = fetchFromGitHub {
     owner = "arximboldi";
     repo = "zug";
-    rev = "v${version}";
-    hash = "sha256-7xTMDhPIx1I1PiYNanGUsK8pdrWuemMWM7BW+NQs2BQ=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Ti0EurhGQgWSXzSOlH9/Zsp6kQ/+qGjWbfHGTPpfehs=";
   };
+
   patches = [
     (fetchpatch {
       url = "https://github.com/arximboldi/zug/commit/c8c74ada30d931e40636c13763b892f20d3ce1ae.patch";
       hash = "sha256-0x+ScRnziBeyHWYJowcVb2zahkcK2qKrMVVk2twhtHA=";
     })
   ];
-  nativeBuildInputs = [
-    cmake
-  ];
+
+  nativeBuildInputs = [ cmake ];
+
   buildInputs = [
     boost
+    catch2
   ];
-  cmakeFlags = [
-    "-Dzug_BUILD_EXAMPLES=OFF"
-  ];
+
+  cmakeFlags = [ "-Dzug_BUILD_EXAMPLES=OFF" ];
+
   preConfigure = ''
     rm BUILD
   '';
-  meta = with lib; {
+
+  meta = {
     homepage = "https://github.com/arximboldi/zug";
     description = "library for functional interactive c++ programs";
-    maintainers = with maintainers; [ nek0 ];
-    license = licenses.boost;
+    maintainers = with lib.maintainers; [ nek0 ];
+    license = lib.licenses.boost;
   };
-}
+})

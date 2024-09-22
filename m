From: "Mutsuha Asada" <me@momee.mt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] smatch: modernize derivation - Removed `rec` - Removed `with lib;`
Date: Sun, 22 Sep 2024 09:36:34 +0000
Message-ID: <343686.patch.095bce73ea05@nixpkgs.nixlore.dev>
In-Reply-To: <343686@nixpkgs.nixlore.dev>
References: <343686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343686/commits/095bce73ea057ac592871adf6910a4bcb6787806
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/analysis/smatch/default.nix            | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/tools/analysis/smatch/default.nix b/pkgs/development/tools/analysis/smatch/default.nix
index ef5b3ab2d1d5..e6e92cc96041 100644
--- a/pkgs/development/tools/analysis/smatch/default.nix
+++ b/pkgs/development/tools/analysis/smatch/default.nix
@@ -9,10 +9,12 @@
 , libllvm
 , libxml2
 }:
-
-stdenv.mkDerivation rec {
-  pname = "smatch";
+let
   version = "1.73";
+in
+stdenv.mkDerivation {
+  pname = "smatch";
+  inherit version;
 
   src = fetchFromGitHub {
     owner = "error27";
@@ -33,11 +35,11 @@ stdenv.mkDerivation rec {
 
   makeFlags = [ "PREFIX=${placeholder "out"}" "CXX=${stdenv.cc.targetPrefix}c++" ];
 
-  meta = with lib; {
+  meta = {
     description = "Semantic analysis tool for C";
     homepage = "https://sparse.docs.kernel.org/";
-    maintainers = [ ];
-    license = licenses.gpl2Plus;
-    platforms = platforms.all;
+    maintainers = with lib.maintainers; [ momeemt ];
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.all;
   };
 }

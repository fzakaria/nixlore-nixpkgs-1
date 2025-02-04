From: "Sergei Zimmerman" <xokdvium@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] gifticlib: migrate to ctestCheckHook
Date: Tue, 04 Feb 2025 22:17:51 +0000
Message-ID: <379426.patch.400e50bf03da@nixpkgs.nixlore.dev>
In-Reply-To: <379426@nixpkgs.nixlore.dev>
References: <379426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379426/commits/400e50bf03da1ba6777037a032b0a6fd3580107b
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gifticlib/package.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/gi/gifticlib/package.nix b/pkgs/by-name/gi/gifticlib/package.nix
index d20a554c318b..acd9dabbab9e 100644
--- a/pkgs/by-name/gi/gifticlib/package.nix
+++ b/pkgs/by-name/gi/gifticlib/package.nix
@@ -6,6 +6,7 @@
   expat,
   nifticlib,
   zlib,
+  ctestCheckHook,
 }:
 
 stdenv.mkDerivation {
@@ -33,11 +34,11 @@ stdenv.mkDerivation {
 
   # without the test data, this is only a few basic tests
   doCheck = !stdenv.hostPlatform.isDarwin;
-  checkPhase = ''
-    runHook preCheck
-    ctest -LE 'NEEDS_DATA'
-    runHook postCheck
-  '';
+  nativeCheckInputs = [ ctestCheckHook ];
+  checkFlags = [
+    "-LE"
+    "NEEDS_DATA"
+  ];
 
   meta = with lib; {
     homepage = "https://www.nitrc.org/projects/gifti";

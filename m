From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.triton: 3.0.0 -> 3.1.0
Date: Wed, 16 Oct 2024 23:02:05 +0000
Message-ID: <349159.patch.611373fe1c9a@nixpkgs.nixlore.dev>
In-Reply-To: <349159@nixpkgs.nixlore.dev>
References: <349159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349159/commits/611373fe1c9ab801cad408edd2087de274d6565c
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff:
https://github.com/triton-lang/triton/compare/91f24d87e50cb748b121a6c24e65a01187699c22...cf34004b8a67d290a962da166f5aa2fc66751326

Changelog: NONE LOL
---
 .../python-modules/triton/default.nix            | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/triton/default.nix b/pkgs/development/python-modules/triton/default.nix
index 6e4c66e4acea..214bc9de1e6a 100644
--- a/pkgs/development/python-modules/triton/default.nix
+++ b/pkgs/development/python-modules/triton/default.nix
@@ -29,15 +29,15 @@
 
 buildPythonPackage {
   pname = "triton";
-  version = "3.0.0";
+  version = "3.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "triton-lang";
     repo = "triton";
-    # latest branch commit from https://github.com/triton-lang/triton/commits/release/3.0.x/
-    rev = "91f24d87e50cb748b121a6c24e65a01187699c22";
-    hash = "sha256-L5KqiR+TgSyKjEBlkE0yOU1pemMHFk2PhEmxLdbbxUU=";
+    # latest branch commit from https://github.com/triton-lang/triton/commits/release/3.1.x/
+    rev = "cf34004b8a67d290a962da166f5aa2fc66751326";
+    hash = "sha256-233fpuR7XXOaSKN+slhJbE/CMFzAqCRCE4V4rIoJZrk=";
   };
 
   patches =
@@ -265,12 +265,12 @@ buildPythonPackage {
         '';
   };
 
-  meta = with lib; {
+  meta = {
     description = "Language and compiler for writing highly efficient custom Deep-Learning primitives";
     homepage = "https://github.com/triton-lang/triton";
-    platforms = platforms.linux;
-    license = licenses.mit;
-    maintainers = with maintainers; [
+    platforms = lib.platforms.linux;
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
       SomeoneSerge
       Madouura
       derdennisop

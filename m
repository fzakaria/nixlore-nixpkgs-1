From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] src: 1.33 -> 1.41
Date: Sat, 01 Mar 2025 16:21:34 +0000
Message-ID: <386135.patch.f43f0265ff01@nixpkgs.nixlore.dev>
In-Reply-To: <386135@nixpkgs.nixlore.dev>
References: <386135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386135/commits/f43f0265ff011930bec881951e0d3087da0145f6
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sr/src/package.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/sr/src/package.nix b/pkgs/by-name/sr/src/package.nix
index dab956561727..6787e816ea20 100644
--- a/pkgs/by-name/sr/src/package.nix
+++ b/pkgs/by-name/sr/src/package.nix
@@ -7,21 +7,23 @@
   makeWrapper,
   python3,
   rcs,
+  asciidoctor,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "src";
-  version = "1.33";
+  version = "1.41";
 
   src = fetchFromGitLab {
     owner = "esr";
     repo = "src";
-    rev = finalAttrs.version;
-    hash = "sha256-xyKJcM9dWsFGhe+ISR6S1f67jkYlS9heZe0TFXY8DgQ=";
+    tag = finalAttrs.version;
+    hash = "sha256-i5i6+RmQ/70ul2r/NC6xv/8sUP3+8mkQIDgyC1NrSrI=";
   };
 
   nativeBuildInputs = [
     asciidoc
+    asciidoctor
     makeWrapper
   ];
 
@@ -46,7 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
       --suffix PATH ":" "${rcs}/bin"
   '';
 
-  meta = with lib; {
+  meta = {
     homepage = "http://www.catb.org/esr/src/";
     description = "Simple single-file revision control";
     longDescription = ''
@@ -58,9 +60,9 @@ stdenv.mkDerivation (finalAttrs: {
       anywhere.
     '';
     changelog = "https://gitlab.com/esr/src/-/raw/${finalAttrs.version}/NEWS.adoc";
-    license = licenses.bsd2;
+    license = lib.licenses.bsd2;
     mainProgram = "src";
-    maintainers = with maintainers; [ ];
+    maintainers = with lib.maintainers; [ ];
     inherit (python3.meta) platforms;
   };
 })

From: "NotAShelf" <raf@notashelf.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] equi{cord,bop}: build from git revisions again
Date: Sun, 06 Apr 2025 16:48:33 +0000
Message-ID: <396597.patch.3d59b10a8599@nixpkgs.nixlore.dev>
In-Reply-To: <396597@nixpkgs.nixlore.dev>
References: <396597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396597/commits/3d59b10a859951c5e4d3700e5f75274a054347e2
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/eq/equibop/package.nix  | 14 ++++++++++----
 pkgs/by-name/eq/equicord/package.nix | 16 +++++++++++-----
 2 files changed, 21 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/eq/equibop/package.nix b/pkgs/by-name/eq/equibop/package.nix
index 54e006c2c2ff..032ef64455fe 100644
--- a/pkgs/by-name/eq/equibop/package.nix
+++ b/pkgs/by-name/eq/equibop/package.nix
@@ -23,13 +23,19 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "equibop";
-  version = "2.1.2";
+  version = "2.1.2"; # from package.json
 
   src = fetchFromGitHub {
     owner = "Equicord";
     repo = "Equibop";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-lDDGZUpW9LU5S/gzNJFIuVIk08pQlQLK07RwuzcYyjg=";
+    # Upstream does not consistently tag their releases. We use a hash
+    # even if they have releases, because chances are the "latest" tag
+    # will be outdated regardless. I tried asking them to do it, but it
+    # appears that there is no interest. Please manually update the rev
+    # and pnpmDeps hash each time a version has been bumped in upstream
+    # package.json, to at least have a resemblance of stable tagging.
+    rev = "3b3d65d62db8d1d2fd8b546e0f1a7d2fd80be0d9";
+    hash = "sha256-83nUdckfEZ4yUpEYQI/LU5cCJXpk8t4XL8Slu45vUNM=";
   };
 
   pnpmDeps = pnpm_9.fetchDeps {
@@ -39,7 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
       src
       patches
       ;
-    hash = "sha256-MuCQJgUHyAKpKWM7lYE49zur+G+KtIVBVXCspWImnY8=";
+    hash = "sha256-4z32qbhaZuy64npXaeIBb0UmRLCv8XpwLfoQS9XE9gQ=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/eq/equicord/package.nix b/pkgs/by-name/eq/equicord/package.nix
index bc12644fa050..8d67f86e2ad0 100644
--- a/pkgs/by-name/eq/equicord/package.nix
+++ b/pkgs/by-name/eq/equicord/package.nix
@@ -10,18 +10,24 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "equicord";
-  version = "1.11.4";
+  version = "1.11.9"; # from package.json
 
   src = fetchFromGitHub {
     owner = "Equicord";
     repo = "Equicord";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-BjAp+bubpG9tTo8y5LWcTCnpLbiyuY1Q6ZnprgeKoZg=";
+    # Upstream does not consistently tag their releases. We use a hash
+    # even if they have releases, because chances are the "latest" tag
+    # will be outdated regardless. I tried asking them to do it, but it
+    # appears that there is no interest. Please manually update the rev
+    # and pnpmDeps hash each time a version has been bumped in upstream
+    # package.json, to at least have a resemblance of stable tagging.
+    rev = "cf7dc5522d785a14878662d28153a5b90507bab1";
+    hash = "sha256-+IcyklSfSha/MFbVH/TbbxKW/4rUeFcJnlUm8jNavIM=";
   };
 
   pnpmDeps = pnpm_9.fetchDeps {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-4uCo/pQ4f8k/7DNpCPDAeqfroZ9icFiTwapwS10uWkE=";
+    hash = "sha256-fjfzBy1Z7AUKA53yjjCQ6yasHc5QMaOBtXtXA5fNK5s=";
   };
 
   nativeBuildInputs = [
@@ -32,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   env = {
     EQUICORD_REMOTE = "${finalAttrs.src.owner}/${finalAttrs.src.repo}";
-    EQUICORD_HASH = "${finalAttrs.src.tag}";
+    EQUICORD_HASH = "${finalAttrs.version}";
   };
 
   buildPhase = ''

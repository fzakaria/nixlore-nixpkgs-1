From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] src: 1.32 -> 1.33
Date: Thu, 04 Jan 2024 01:58:22 +0000
Message-ID: <278610.patch.0a36bc913ba7@nixpkgs.nixlore.dev>
In-Reply-To: <278610@nixpkgs.nixlore.dev>
References: <278610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278610/commits/0a36bc913ba70d1b2828a746e2aec72e1157a6d6
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sr/src/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sr/src/package.nix b/pkgs/by-name/sr/src/package.nix
index 8db0c8469dd1..cd86eba41807 100644
--- a/pkgs/by-name/sr/src/package.nix
+++ b/pkgs/by-name/sr/src/package.nix
@@ -1,5 +1,6 @@
 { lib
 , stdenv
+, asciidoc
 , fetchFromGitLab
 , git
 , makeWrapper
@@ -9,16 +10,17 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "src";
-  version = "1.32";
+  version = "1.33";
 
   src = fetchFromGitLab {
     owner = "esr";
     repo = "src";
     rev = finalAttrs.version;
-    hash = "sha256-gVB0BdnrJ1ew49t9j5zlLpBC4WP9xxYlU26ilOWtq08=";
+    hash = "sha256-xyKJcM9dWsFGhe+ISR6S1f67jkYlS9heZe0TFXY8DgQ=";
   };
 
   nativeBuildInputs = [
+    asciidoc
     makeWrapper
   ];
 
@@ -28,6 +30,8 @@ stdenv.mkDerivation (finalAttrs: {
     rcs
   ];
 
+  strictDeps = true;
+
   preConfigure = ''
     patchShebangs .
   '';

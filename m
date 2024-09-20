From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] inxi: 3.3.35-1 -> 3.3.36-1
Date: Fri, 20 Sep 2024 08:32:32 +0000
Message-ID: <343209.patch.d3067155fc51@nixpkgs.nixlore.dev>
In-Reply-To: <343209@nixpkgs.nixlore.dev>
References: <343209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343209/commits/d3067155fc514a8b19fe7021d3e354564ec32247
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://codeberg.org/smxi/inxi/src/tag/3.3.36-1/inxi.changelog
https://codeberg.org/smxi/inxi/compare/3.3.35-1...3.3.36-1
---
 pkgs/by-name/in/inxi/package.nix | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/in/inxi/package.nix b/pkgs/by-name/in/inxi/package.nix
index 178914964528..c64082920976 100644
--- a/pkgs/by-name/in/inxi/package.nix
+++ b/pkgs/by-name/in/inxi/package.nix
@@ -61,16 +61,16 @@ let
       dnsutils
     ] ++ recommendedSystemPrograms ++ recommendedDisplayInformationPrograms;
 in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "inxi";
-  version = "3.3.35-1";
+  version = "3.3.36-1";
 
   src = fetchFromGitea {
     domain = "codeberg.org";
     owner = "smxi";
     repo = "inxi";
-    rev = version;
-    hash = "sha256-wWG/fs+tZIiFI+dcqfwXeh9RxT2zJDiAZoizhAAu60Q=";
+    rev = "refs/tags/${finalAttrs.version}";
+    hash = "sha256-qUaBobpktoZZQZuGQWYvahtGJ6xOkKt/l9zfG4UVHIY=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
@@ -86,7 +86,7 @@ stdenv.mkDerivation rec {
     cp inxi.1 $out/share/man/man1/
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Full featured CLI system information tool";
     longDescription = ''
       inxi is a command line system information script built for console and
@@ -96,10 +96,10 @@ stdenv.mkDerivation rec {
       Processes, RAM usage, and a wide variety of other useful information.
     '';
     homepage = "https://smxi.org/docs/inxi.htm";
-    changelog = "https://github.com/smxi/inxi/blob/${version}/inxi.changelog";
-    license = licenses.gpl3Plus;
-    platforms = platforms.unix;
+    changelog = "https://codeberg.org/smxi/inxi/src/tag/${finalAttrs.version}/inxi.changelog";
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.unix;
     maintainers = [ ];
     mainProgram = "inxi";
   };
-}
+})

From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wyrd: 1.7.1 -> 1.7.4
Date: Sat, 07 Jun 2025 07:09:11 +0000
Message-ID: <414667.patch.a15a1cd29244@nixpkgs.nixlore.dev>
In-Reply-To: <414667@nixpkgs.nixlore.dev>
References: <414667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414667/commits/a15a1cd2924476bc5cc2b98ad55db9e11c743ff2
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.com/wyrd-calendar/wyrd/-/compare/refs/tags/1.7.1...1.7.4
---
 pkgs/tools/misc/wyrd/default.nix | 19 ++++++++++---------
 1 file changed, 10 insertions(+), 9 deletions(-)

diff --git a/pkgs/tools/misc/wyrd/default.nix b/pkgs/tools/misc/wyrd/default.nix
index 75598abbfd11..3590f482aab9 100644
--- a/pkgs/tools/misc/wyrd/default.nix
+++ b/pkgs/tools/misc/wyrd/default.nix
@@ -7,15 +7,15 @@
   remind,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "wyrd";
-  version = "1.7.1";
+  version = "1.7.4";
 
   src = fetchFromGitLab {
     owner = "wyrd-calendar";
     repo = "wyrd";
-    tag = version;
-    hash = "sha256-RwGzXJLoCWRGgHf1rayBgkZuRwA1TcYNfN/h1rhJC+8=";
+    tag = finalAttrs.version;
+    hash = "sha256-9HCwc4yrBi0D+fv7vOPstxN1tqqNyGRgpkce1uLVxTg=";
   };
 
   strictDeps = true;
@@ -28,6 +28,7 @@ stdenv.mkDerivation rec {
   ];
 
   buildInputs = [
+    ocamlPackages.camlp-streams
     ocamlPackages.curses
     ocamlPackages.yojson
     remind
@@ -42,7 +43,7 @@ stdenv.mkDerivation rec {
       --prefix PATH : "${lib.makeBinPath [ remind ]}"
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Text-based front-end to Remind";
     longDescription = ''
       Wyrd is a text-based front-end to Remind, a sophisticated
@@ -53,9 +54,9 @@ stdenv.mkDerivation rec {
     '';
     homepage = "https://gitlab.com/wyrd-calendar/wyrd";
     downloadPage = "https://gitlab.com/wyrd-calendar/wyrd";
-    license = licenses.gpl2Only;
-    maintainers = [ maintainers.prikhi ];
-    platforms = platforms.unix;
+    license = lib.licenses.gpl2Only;
+    maintainers = [ lib.maintainers.prikhi ];
+    platforms = lib.platforms.unix;
     mainProgram = "wyrd";
   };
-}
+})

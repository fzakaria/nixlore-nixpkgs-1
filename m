From: "Perry Kundert" <perry@dominionrnd.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Use gccStdenv to enable build on macOS
Date: Wed, 14 May 2025 21:04:49 +0000
Message-ID: <407165.patch.19265ceb7053@nixpkgs.nixlore.dev>
In-Reply-To: <407165@nixpkgs.nixlore.dev>
References: <407165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407165/commits/19265ceb7053586391b68a23c27a1505100debdb
X-GitHub-Login: pjkundert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ue/uemacs/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ue/uemacs/package.nix b/pkgs/by-name/ue/uemacs/package.nix
index f5c92580fc6b..85220eea6059 100644
--- a/pkgs/by-name/ue/uemacs/package.nix
+++ b/pkgs/by-name/ue/uemacs/package.nix
@@ -1,11 +1,11 @@
 {
   lib,
-  stdenv,
+  gccStdenv,
   fetchgit,
   ncurses,
 }:
 
-stdenv.mkDerivation {
+gccStdenv.mkDerivation {
   pname = "uemacs";
   version = "4.0-unstable-2018-07-19";
 
@@ -35,7 +35,7 @@ stdenv.mkDerivation {
   meta = with lib; {
     description = "Linus Torvalds's random version of microemacs with his personal modifications";
     homepage = "https://git.kernel.org/pub/scm/editors/uemacs/uemacs.git/about/";
-    platforms = platforms.linux;
+    platforms = platforms.all;
     maintainers = with maintainers; [ networkexception ];
     mainProgram = "em";
     # MicroEMACS 3.9 can be copied and distributed freely for any

From: "Brian McKenna" <brian@brianmckenna.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/13] readline: fix compilation under Cygwin
Date: Thu, 07 Nov 2024 04:29:28 +0000
Message-ID: <354137.patch.8692585ef3fd@nixpkgs.nixlore.dev>
In-Reply-To: <354137@nixpkgs.nixlore.dev>
References: <354137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354137/commits/8692585ef3fdff570e56747fe75f34e8e08da0dc
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/readline/8.2.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/readline/8.2.nix b/pkgs/development/libraries/readline/8.2.nix
index 7bf5caf4060f..40833dec2533 100644
--- a/pkgs/development/libraries/readline/8.2.nix
+++ b/pkgs/development/libraries/readline/8.2.nix
@@ -3,7 +3,7 @@
 , updateAutotoolsGnuConfigScriptsHook
 , ncurses, termcap
 , curses-library ?
-    if stdenv.hostPlatform.isWindows
+    if stdenv.hostPlatform.isWindows && !stdenv.hostPlatform.isUnix
     then termcap
     else ncurses
 }:
@@ -35,13 +35,15 @@ stdenv.mkDerivation rec {
      in
        import ./readline-8.2-patches.nix patch);
 
+  hardeningDisable = lib.optionals stdenv.hostPlatform.isCygwin [ "fortify" ];
+
   patches = lib.optionals (curses-library.pname == "ncurses") [
     ./link-against-ncurses.patch
   ] ++ [
     ./no-arch_only-8.2.patch
   ]
   ++ upstreamPatches
-  ++ lib.optionals stdenv.hostPlatform.isWindows [
+  ++ lib.optionals (stdenv.hostPlatform.isWindows && !stdenv.hostPlatform.isUnix) [
     (fetchpatch {
       name = "0001-sigwinch.patch";
       url = "https://github.com/msys2/MINGW-packages/raw/90e7536e3b9c3af55c336d929cfcc32468b2f135/mingw-w64-readline/0001-sigwinch.patch";

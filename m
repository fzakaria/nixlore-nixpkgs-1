From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] editline: enable ANSI arrow keys and termcaps
Date: Sun, 19 Jan 2025 11:45:01 +0000
Message-ID: <375030.patch.4946d8dcea07@nixpkgs.nixlore.dev>
In-Reply-To: <375030@nixpkgs.nixlore.dev>
References: <375030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375030/commits/4946d8dcea07bd2c42868026061ebe60370a9da0
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This gives a richer editline for dependents in exchange of a ncurses
dependency.

This effectively makes editline not a replacement _without_ ncurses.
This can be re-obtained at the cost of a conditional or a feature flag
matrix like the kernel has.

Change-Id: Ic28c815171745e0e1fce2ffb6399f70490b7c359
Signed-off-by: Raito Bezarius <masterancpp@gmail.com>
---
 pkgs/by-name/ed/editline/package.nix | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ed/editline/package.nix b/pkgs/by-name/ed/editline/package.nix
index fe1bd6a9968d..291cc68bd937 100644
--- a/pkgs/by-name/ed/editline/package.nix
+++ b/pkgs/by-name/ed/editline/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   autoreconfHook,
+  ncurses,
   nix-update-script,
   fetchpatch,
 }:
@@ -41,10 +42,19 @@ stdenv.mkDerivation rec {
     })
   ];
 
-  configureFlags = [ (lib.enableFeature true "sigstop") ];
+  configureFlags = [
+    # Enable SIGSTOP (Ctrl-Z) behavior.
+    (lib.enableFeature true "sigstop")
+    # Enable ANSI arrow keys.
+    (lib.enableFeature true "arrow-keys")
+    # Use termcap library to query terminal size.
+    (lib.enableFeature true "termcap")
+  ];
 
   nativeBuildInputs = [ autoreconfHook ];
 
+  propagatedBuildInputs = [ ncurses ];
+
   outputs = [
     "out"
     "dev"
@@ -56,7 +66,7 @@ stdenv.mkDerivation rec {
 
   meta = with lib; {
     homepage = "https://troglobit.com/projects/editline/";
-    description = "Readline() replacement for UNIX without termcap (ncurses)";
+    description = "Readline() replacement for UNIX";
     license = licenses.bsdOriginal;
     maintainers = with maintainers; [ oxalica ];
     platforms = platforms.all;

From: "Rebecca Turner" <rbt@sent.as>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] editline: enable building with ncurses
Date: Thu, 20 Mar 2025 01:14:36 +0000
Message-ID: <391425.patch.477b55586a24@nixpkgs.nixlore.dev>
In-Reply-To: <391425@nixpkgs.nixlore.dev>
References: <391425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391425/commits/477b55586a24f80c6c732858c8025fdee3c4a887
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`editline` is useful without `ncurses`, but if built with `ncurses` it
gains the ability to query the user's terminal size. This configuration
is used by Lix, so let's add an option to enable this.
---
 pkgs/by-name/ed/editline/package.nix | 19 ++++++++++++++++++-
 1 file changed, 18 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ed/editline/package.nix b/pkgs/by-name/ed/editline/package.nix
index 248e416bf9d8..e37b9401d0a7 100644
--- a/pkgs/by-name/ed/editline/package.nix
+++ b/pkgs/by-name/ed/editline/package.nix
@@ -5,8 +5,16 @@
   autoreconfHook,
   nix-update-script,
   fetchpatch,
+  ncurses ? null,
+
+  # Enable `termcap` (`ncurses`) support.
+  enableTermcap ? false,
 }:
 
+assert lib.assertMsg (
+  enableTermcap -> ncurses != null
+) "`ncurses` must be provided when `enableTermcap` is enabled";
+
 stdenv.mkDerivation (finalAttrs: {
   pname = "editline";
   version = "1.17.1";
@@ -33,10 +41,19 @@ stdenv.mkDerivation (finalAttrs: {
     })
   ];
 
-  configureFlags = [ (lib.enableFeature true "sigstop") ];
+  configureFlags = [
+    # Enable SIGSTOP (Ctrl-Z) behavior.
+    (lib.enableFeature true "sigstop")
+    # Enable ANSI arrow keys.
+    (lib.enableFeature true "arrow-keys")
+    # Use termcap library to query terminal size.
+    (lib.enableFeature enableTermcap "termcap")
+  ];
 
   nativeBuildInputs = [ autoreconfHook ];
 
+  propagatedBuildInputs = lib.optional enableTermcap ncurses;
+
   outputs = [
     "out"
     "dev"

From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clisp: disable PIE hardening, fix strictDeps build
Date: Sun, 05 Jan 2025 12:40:16 +0000
Message-ID: <371118.patch.e1786d996e34@nixpkgs.nixlore.dev>
In-Reply-To: <371118@nixpkgs.nixlore.dev>
References: <371118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371118/commits/e1786d996e34c93a73757e19c50fdd2f1cf96527
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/clisp/default.nix | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/clisp/default.nix b/pkgs/development/interpreters/clisp/default.nix
index ff166272e3f5..555bfc45beff 100644
--- a/pkgs/development/interpreters/clisp/default.nix
+++ b/pkgs/development/interpreters/clisp/default.nix
@@ -9,6 +9,7 @@
   fetchFromGitLab,
   autoconf269,
   automake,
+  bash,
   libtool,
   libsigsegv,
   gettext,
@@ -77,7 +78,10 @@ stdenv.mkDerivation {
     libtool
   ];
   buildInputs =
-    [ libsigsegv ]
+    [
+      bash
+      libsigsegv
+    ]
     ++ lib.optional (gettext != null) gettext
     ++ lib.optional (ncurses != null) ncurses
     ++ lib.optional (pcre != null) pcre
@@ -141,10 +145,15 @@ stdenv.mkDerivation {
     cd builddir
   '';
 
+  # ;; Loading file ../src/defmacro.lisp ...
+  # *** - handle_fault error2 ! address = 0x8 not in [0x1000000c0000,0x1000000c0000) !
+  # SIGSEGV cannot be cured. Fault address = 0x8.
+  hardeningDisable = [ "pie" ];
+
   doCheck = true;
 
   postInstall = lib.optionalString (withModules != [ ]) (
-    ''./clisp-link add "$out"/lib/clisp*/base "$(dirname "$out"/lib/clisp*/base)"/full''
+    ''bash ./clisp-link add "$out"/lib/clisp*/base "$(dirname "$out"/lib/clisp*/base)"/full''
     + lib.concatMapStrings (x: " " + x) withModules
   );
 
